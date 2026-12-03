import Foundation
import Observation

@Observable
public class HomeViewModel {
    public var raffles: [Raffle] = []
    public var isLoading: Bool = false
    public var isRefreshing: Bool = false
    public var errorMessage: String? = nil
    public var showDeleteAlert: Bool = true
    public var showMarkedTicketsAlert: Bool = true
    public var selectedFilter: Int = Constantes.filterAll

    public init() {}

    public func loadData() async {
        isLoading = true
        errorMessage = nil
        raffles = LocalRepository.shared.getRaffles()
        isLoading = false
    }

    public func refresh() async {
        isRefreshing = true
        await loadData()
        isRefreshing = false
    }

    public func deleteRaffle(localId: Int64) {
        LocalRepository.shared.deleteRaffle(localId: localId)
        raffles = LocalRepository.shared.getRaffles()
    }
}
