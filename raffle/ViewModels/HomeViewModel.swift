import Foundation
import Observation

@Observable
public class HomeViewModel {
    public var raffles: [Raffle] = []
    public var isLoading: Bool = false
    public var errorMessage: String? = nil
    public var selectedFilterIndex: Int = 0 // 0: Todas, 1: Ativas, 2: Finalizadas

    public init() {
        Task { await loadRaffles() }
    }

    public func loadRaffles() async {
        isLoading = true
        errorMessage = nil
        try? await Task.sleep(nanoseconds: 200_000_000)
        self.raffles = LocalRepository.shared.getRaffles()
        isLoading = false
    }

    public var filteredRaffles: [Raffle] {
        switch selectedFilterIndex {
        case 1:
            return raffles.filter { item in item.stCam == 1 }
        case 2:
            return raffles.filter { item in item.stCam == 0 }
        default:
            return raffles
        }
    }
}
