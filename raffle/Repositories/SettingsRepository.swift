import Foundation

public class SettingsRepository {
    public static let shared = SettingsRepository()
    private let userDefaults = UserDefaults.standard

    private let keyLastAppOpenTime = "last_app_open_time"
    private let keyLastInterstitialTime = "last_interstitial_time"
    private let keyLastSubCardShowTime = "last_sub_card_show_time"

    public func setLastAppOpenTime(_ time: Int64) {
        userDefaults.set(time, forKey: keyLastAppOpenTime)
    }

    public func getLastAppOpenTime() -> Int64 {
        return Int64(userDefaults.integer(forKey: keyLastAppOpenTime))
    }

    public func setLastInterstitialTime(_ time: Int64) {
        userDefaults.set(time, forKey: keyLastInterstitialTime)
    }

    public func getLastInterstitialTime() -> Int64 {
        return Int64(userDefaults.integer(forKey: keyLastInterstitialTime))
    }

    public func canShowAdByTime() -> Bool {
        let now = Int64(Date().timeIntervalSince1970)
        let elapsedAppOpen = now - getLastAppOpenTime()
        let elapsedInterstitial = now - getLastInterstitialTime()
        return elapsedAppOpen >= 60 && elapsedInterstitial >= 60
    }
}
