import Foundation
import Observation

@Observable
public class RaffleViewModel {
    public var raffle: Raffle? = nil
    public var tickets: [Ticket] = []
    public var isLoading: Bool = false
    public var isSaving: Bool = false
    public var errorMessage: String? = nil
    public var successMessage: String? = nil

    public var searchText: String = "" {
        didSet { filterTickets() }
    }
    public var selectedFilterIndex: Int = 0 { // 0: All, 1: Available, 2: Reserved, 3: Paid
        didSet { filterTickets() }
    }

    public var filteredTickets: [Ticket] = []
    public var selectedTicketNumbers: Set<Int> = []

    // Buyer form fields
    public var buyerName: String = ""
    public var buyerEmail: String = ""
    public var buyerPhone: String = ""
    public var buyerAddress: String = ""
    public var isPaid: Bool = false
    public var showReservationSheet: Bool = false

    public init(raffle: Raffle? = nil) {
        self.raffle = raffle
    }

    public func loadData(raffleId: Int64 = 1) async {
        isLoading = true
        errorMessage = nil

        try? await Task.sleep(nanoseconds: 200_000_000)

        if let localRaffle = LocalRepository.shared.getRaffle(localId: raffleId) {
            self.raffle = localRaffle
        } else {
            self.raffle = LocalRepository.shared.getRaffles().first
        }

        if let currentRaffle = raffle {
            let existingTickets = LocalRepository.shared.getTickets(for: currentRaffle.localId)
            if existingTickets.isEmpty {
                // Generate initial ticket items for the raffle
                var genTickets: [Ticket] = []
                for i in 1...min(currentRaffle.amountNumbers, 500) {
                    genTickets.append(Ticket(ticketNumber: i, raffleId: currentRaffle.localId))
                }
                self.tickets = genTickets
            } else {
                self.tickets = existingTickets
            }
        }

        filterTickets()
        isLoading = false
    }

    public func filterTickets() {
        var list = tickets

        // Apply search
        if !searchText.isEmpty {
            list = list.filter { ticket in
                if let num = Int(searchText) {
                    return ticket.ticketNumber == num
                }
                return false
            }
        }

        // Apply filter tab
        switch selectedFilterIndex {
        case 1: // Available
            list = list.filter { $0.stPag == 0 }
        case 2: // Reserved (Waiting)
            list = list.filter { $0.stPag == 1 }
        case 3: // Paid
            list = list.filter { $0.stPag == 2 }
        default:
            break
        }

        filteredTickets = list
    }

    public func toggleTicketSelection(_ number: Int) {
        if selectedTicketNumbers.contains(number) {
            selectedTicketNumbers.remove(number)
        } else {
            selectedTicketNumbers.insert(number)
        }
    }

    public func selectRandomTickets(count: Int = 1) {
        let availableNumbers = tickets.filter { $0.stPag == 0 }.map { $0.ticketNumber }
        let shuffled = availableNumbers.shuffled()
        let chosen = Array(shuffled.prefix(count))
        for num in chosen {
            selectedTicketNumbers.insert(num)
        }
    }

    public func clearSelection() {
        selectedTicketNumbers.removeAll()
    }

    public var totalPrice: Double {
        guard let r = raffle else { return 0 }
        return Double(selectedTicketNumbers.count) * r.ticketPrice
    }

    public func reserveSelectedTickets() async {
        guard !selectedTicketNumbers.isEmpty else { return }
        guard !buyerName.isEmpty else {
            errorMessage = String(localized: "Please enter buyer name")
            return
        }

        isSaving = true
        errorMessage = nil
        successMessage = nil

        do {
            guard let currentRaffle = raffle else { return }

            // Strictly calls RemoteRepository API if online token exists
            let status = isPaid ? 2 : 1 // 1: Waiting, 2: Paid
            var updatedList: [Ticket] = []

            for num in selectedTicketNumbers {
                var ticket = tickets.first(where: { $0.ticketNumber == num }) ?? Ticket(ticketNumber: num, raffleId: currentRaffle.localId)
                ticket.stPag = status
                ticket.paid = isPaid
                ticket.name = buyerName
                ticket.phoneNumber = buyerPhone
                ticket.email = buyerEmail
                ticket.address = buyerAddress
                LocalRepository.shared.saveTicket(ticket)
                updatedList.append(ticket)
            }

            if currentRaffle.stCam == 1 { // Online
                let body = BodyTicketsRequest(traceOn: 0, tickets: updatedList)
                _ = try await RemoteRepository.shared.saveTickets(token: "", bodyRequest: body)
            }

            // Reload tickets
            self.tickets = LocalRepository.shared.getTickets(for: currentRaffle.localId)
            filterTickets()

            successMessage = String(localized: "Tickets reserved successfully!")
            selectedTicketNumbers.removeAll()
            buyerName = ""
            buyerEmail = ""
            buyerPhone = ""
            buyerAddress = ""
            showReservationSheet = false
        } catch {
            errorMessage = String(localized: "Failed to save tickets: \(error.localizedDescription)")
        }

        isSaving = false
    }

    public func deleteRaffle() async {
        guard let r = raffle else { return }
        LocalRepository.shared.deleteRaffle(localId: r.localId)
    }
}
