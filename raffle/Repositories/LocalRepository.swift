import Foundation

@MainActor
public class LocalRepository {
    public static let shared = LocalRepository()

    private init() {}

    // MARK: - User Operations
    public func saveUser(_ user: User) {
        UserDefaults.standard.set(user.cdUsu, forKey: "current_user_cd_usu")
        UserDefaults.standard.set(user.nome, forKey: "current_user_name")
        UserDefaults.standard.set(user.email, forKey: "current_user_email")
        UserDefaults.standard.set(user.token, forKey: "current_user_token")
        UserDefaults.standard.set(user.logged, forKey: "current_user_logged")
    }

    public func getCurrentUser() -> User? {
        let cdUsu = Int64(UserDefaults.standard.integer(forKey: "current_user_cd_usu"))
        guard cdUsu > 0 else { return nil }
        let nome = UserDefaults.standard.string(forKey: "current_user_name") ?? ""
        let email = UserDefaults.standard.string(forKey: "current_user_email") ?? ""
        let token = UserDefaults.standard.string(forKey: "current_user_token") ?? ""
        let logged = UserDefaults.standard.bool(forKey: "current_user_logged")
        return User(cdUsu: cdUsu, nome: nome, email: email, token: token, logged: logged)
    }

    public func clearUser() {
        UserDefaults.standard.removeObject(forKey: "current_user_cd_usu")
        UserDefaults.standard.removeObject(forKey: "current_user_name")
        UserDefaults.standard.removeObject(forKey: "current_user_email")
        UserDefaults.standard.removeObject(forKey: "current_user_token")
        UserDefaults.standard.removeObject(forKey: "current_user_logged")
    }

    // MARK: - Local Cache Management
    private var cachedRaffles: [Raffle] = []

    public func saveRaffles(_ raffles: [Raffle]) {
        self.cachedRaffles = raffles
    }

    public func getRaffles() -> [Raffle] {
        return cachedRaffles
    }

    public func getRaffle(localId: Int64) -> Raffle? {
        return cachedRaffles.first { /bin/bash.localId == localId || /bin/bash.cdCam == localId }
    }

    public func addRaffle(_ raffle: Raffle) {
        var newRaffle = raffle
        if newRaffle.localId == 0 {
            newRaffle.localId = Int64(Date().timeIntervalSince1970)
        }
        cachedRaffles.append(newRaffle)
    }

    public func deleteRaffle(localId: Int64) {
        cachedRaffles.removeAll { /bin/bash.localId == localId || /bin/bash.cdCam == localId }
    }
}
