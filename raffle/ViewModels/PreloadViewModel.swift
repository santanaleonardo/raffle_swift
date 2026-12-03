import Foundation
import Observation

@Observable
public class PreloadViewModel {
    public var isLoading: Bool = true
    public var errorMessage: String? = nil

    public init() {}

    public func initializeApp(completion: @escaping () -> Void) {
        isLoading = true
        Task {
            await Global.loadRemoveAds()
            await RemoteConfigManager.shared.fetchAndCacheUrl()
            try? await Task.sleep(nanoseconds: 1_000_000_000) // 1 second load
            await MainActor.run {
                isLoading = false
                completion()
            }
        }
    }
}
