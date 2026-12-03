import Foundation
import Observation

@Observable
public class TicketViewModel {
    public var raffle: Raffle = Raffle()
    public var tickets: [Ticket] = []
    public var awards: [Award] = []
    public var message: String = ""
    public var isGeneratingImages: Bool = false
    public var shareDrawDate: Bool = true
    public var sharePixKey: Bool = false
    public var sharePaid: Bool = true

    public init() {}

    public func loadData() {
        if let currentRaffle = Global.raffle {
            raffle = currentRaffle
        }
        if !Global.tickets.isEmpty {
            tickets = Global.tickets
        } else {
            tickets = [
                Ticket(id: 1, raffleId: 1, ticketNumber: 1, paid: true, buyerName: "Alice"),
                Ticket(id: 2, raffleId: 1, ticketNumber: 2, paid: false, buyerName: "Bob")
            ]
        }
    }
}
