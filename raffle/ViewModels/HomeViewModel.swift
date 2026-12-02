import Foundation
import Observation

@Observable
public class HomeViewModel {
    public var raffles: [Raffle] = []
    public var isLoading: Bool = false
    public var errorMessage: String? = nil
    public var selectedFilterIndex: Int = 0 // 0: Todas, 1: Ativas, 2: Finalizadas

    public init() {
        loadSampleData()
    }

    public func loadRaffles() async {
        isLoading = true
        errorMessage = nil
        try? await Task.sleep(nanoseconds: 500_000_000)
        if raffles.isEmpty {
            loadSampleData()
        }
        isLoading = false
    }

    private func loadSampleData() {
        raffles = [
            Raffle(
                localId: 1,
                cdCam: 101,
                name: "Ação do iPhone 15 Pro",
                amountNumbers: 100,
                drawDate: "2026-12-25",
                ticketPrice: 10.0,
                drawnNumbers: 45,
                sync: true,
                stCam: 1,
                description: "Rifa beneficente de fim de ano"
            ),
            Raffle(
                localId: 2,
                cdCam: 102,
                name: "Rifa do Play Station 5",
                amountNumbers: 500,
                drawDate: "2026-12-31",
                ticketPrice: 5.0,
                drawnNumbers: 120,
                sync: false,
                stCam: 1,
                description: "Concorra a um PS5 novinho"
            )
        ]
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
