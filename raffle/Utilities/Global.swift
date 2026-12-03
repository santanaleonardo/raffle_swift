import Foundation

public class Global {
    public static var raffle: Raffle? = nil
    public static var removeAds: Bool? = nil
    public static var tickets: [Ticket] = []
    public static var isRating: Bool = false
    public static var traceOn: Int = 0
    public static var isOnlineRaffle: Bool = false
    public static var askShowRanking: Bool = false
    public static var askEmail: Bool = false
    public static var askDrawLocal: Bool = false
    public static var synchronizing: Bool = false
    public static var showSubscriptionCardInPreload: Bool = true

    public static func reset() {
        isRating = false
    }

    public static func loadRemoveAds() async {
        if removeAds == nil || removeAds == false {
            let purchaseProVersion = Aux.getBoolPreference(Constantes.sharedPreferencePurchaseProVersion, defaultValue: false)
            if purchaseProVersion {
                removeAds = true
            }
        }
    }
}
