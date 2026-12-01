import Combine
import Foundation

public class AdManager: ObservableObject {
    public static let shared = AdManager()

    @Published public var isAdReady: Bool = false

    private init() {}

    public func loadInterstitialAd() {
        // Integração do Google Mobile Ads SDK (GADInterstitialAd)
        print("Carregando anúncio intersticial...")
    }

    public func showInterstitialAd() {
        print("Exibindo anúncio intersticial...")
    }
}
