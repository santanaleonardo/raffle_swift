import Foundation
import Observation

@Observable
public class ShareRaffleViewModel {
    public var raffle: Raffle = Raffle()
    public var message: String = "Check out this raffle: "
    public var isGeneratingImages: Bool = false
    public var shareDrawDate: Bool = true
    public var singleImageSize: Int = 0
    public var shareOnlAvailable: Bool = false
    public var tickets: [Ticket] = []
    public var filteredTickets: [Ticket] = []
    public var awards: [Award] = []

    public init() {}

    public func loadData() {
        if let currentRaffle = Global.raffle {
            raffle = currentRaffle
            message = "Participate in '\(raffle.name)' for only $\(raffle.ticketPrice) per ticket! Pix Key: \(raffle.pixKey ?? "")"

            // Generate mock tickets
            var tList: [Ticket] = []
            for i in 1...raffle.amountNumbers {
                tList.append(Ticket(id2: Int64(i), ticketNumber: i, raffleId: raffle.localId, paid: i % 2 == 0))
            }
            tickets = tList
            filteredTickets = tList
        }
    }

    public func setShareOnlAvailable(_ onlyAvailable: Bool) {
        shareOnlAvailable = onlyAvailable
        if onlyAvailable {
            filteredTickets = tickets.filter { !$0.paid }
        } else {
            filteredTickets = tickets
        }
    }
}
