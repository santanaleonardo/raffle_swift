import Foundation

public class RemoteConfigManager {
    public static let shared = RemoteConfigManager()

    private let prefsName = "api_prefs"
    private let keyBaseUrl = "base_url_api"
    private let defaultBaseUrl = Constantes.apiBaseUrl

    private init() {}

    public func getUrl() -> String {
        let defaults = UserDefaults(suiteName: prefsName) ?? UserDefaults.standard
        let savedUrl = defaults.string(forKey: keyBaseUrl)
        if let savedUrl = savedUrl, savedUrl.hasPrefix("https://") {
            return savedUrl
        }
        return defaultBaseUrl
    }

    public func saveUrl(_ url: String) {
        let defaults = UserDefaults(suiteName: prefsName) ?? UserDefaults.standard
        defaults.set(url, forKey: keyBaseUrl)
    }

    public func fetchAndCacheUrl() async {
        // Simulated remote config fetch
        print("RemoteConfigManager fetchAndCacheUrl executed.")
    }
}
