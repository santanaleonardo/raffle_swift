import Foundation
import Observation

@Observable
public class RankingViewModel {
    public var raffle: Raffle = Raffle()
    public var ranking: [Ranking] = []
    public var isLoading: Bool = false
    public var errorMessage: String? = nil

    public init() {}

    public func loadData() {
        isLoading = true
        if let currentRaffle = Global.raffle {
            raffle = currentRaffle
            // Fetch rankings from local repository
            ranking = LocalRepository.shared.getBuyerRanking(raffleId: raffle.localId)
        } else {
            ranking = [
                Ranking(name: "John Doe", email: "john@example.com", phoneNumber: "+123456789", cdUsu: 1, total: 5),
                Ranking(name: "Jane Smith", email: "jane@example.com", phoneNumber: "+987654321", cdUsu: 2, total: 3)
            ]
        }
        isLoading = false
    }

    public func getTickets(for rankingItem: Ranking) -> [Ticket] {
        return LocalRepository.shared.getTickets(for: raffle.localId).filter { ticket in
            ticket.buyerName == rankingItem.name || ticket.buyerPhone == rankingItem.phoneNumber
        }
    }
}
