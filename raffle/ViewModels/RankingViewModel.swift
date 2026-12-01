import Foundation
import Observation

@Observable
public class RankingViewModel {
    public var isLoading: Bool = false
    public var errorMessage: String? = nil

    public init() {}

    public func loadData() async {
        isLoading = true
        isLoading = false
        // Lógica da tela Ranking
    }
}
