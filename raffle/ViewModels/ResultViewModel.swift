import Foundation
import Observation

@Observable
public class ResultViewModel {
    public var raffle: Raffle = Raffle()
    public var winners: [Winner] = []
    public var isLoading: Bool = false
    public var errorMessage: String? = nil

    public init() {}

    public func loadData() {
        isLoading = true
        if let currentRaffle = Global.raffle {
            raffle = currentRaffle
            winners = [
                Winner(id: 1, raffleId: raffle.localId, position: 1, ticketNumber: 45, buyerName: "John Doe"),
                Winner(id: 2, raffleId: raffle.localId, position: 2, ticketNumber: 12, buyerName: "Jane Smith")
            ]
        }
        isLoading = false
    }

    public func drawWinners() {
        // Draw winning numbers
        winners = [
            Winner(id: 1, raffleId: raffle.localId, position: 1, ticketNumber: Int.random(in: 1...100), buyerName: "Lucky Winner")
        ]
    }
}
