import Combine
import Foundation

public class AdManager: ObservableObject {
    public static let shared = AdManager()

    @Published public var isAdReady: Bool = false

    private init() {}

    public func loadInterstitialAd() {
        // Integration with Google Mobile Ads SDK (GADInterstitialAd)
        print("Loading interstitial ad...")
    }

    public func showInterstitialAd() {
        print("Showing interstitial ad...")
    }
}
