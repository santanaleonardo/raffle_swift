import Foundation

@MainActor
public class LocalRepository {
    public static let shared = LocalRepository()

    private var raffles: [Raffle] = []
    private var ticketsMap: [Int64: [Ticket]] = [:]
    private var currentUser: User? = nil

    private init() {}

    public func saveUser(_ user: User) {
        self.currentUser = user
        UserDefaults.standard.set(user.cdUsu, forKey: "cd_usu")
        UserDefaults.standard.set(user.nome, forKey: "nome")
        UserDefaults.standard.set(user.email, forKey: "email")
        UserDefaults.standard.set(user.token, forKey: "token")
    }

    public func getCurrentUser() -> User? {
        if let user = currentUser { return user }
        let cdUsu = Int64(UserDefaults.standard.integer(forKey: "cd_usu"))
        guard cdUsu > 0 else { return nil }
        let nome = UserDefaults.standard.string(forKey: "nome") ?? ""
        let email = UserDefaults.standard.string(forKey: "email") ?? ""
        let token = UserDefaults.standard.string(forKey: "token") ?? ""
        return User(cdUsu: cdUsu, nome: nome, email: email, token: token, logged: true)
    }

    public func clearUser() {
        self.currentUser = nil
        UserDefaults.standard.removeObject(forKey: "cd_usu")
        UserDefaults.standard.removeObject(forKey: "nome")
        UserDefaults.standard.removeObject(forKey: "email")
        UserDefaults.standard.removeObject(forKey: "token")
    }

    public func getRaffles() -> [Raffle] {
        return raffles
    }

    public func getRaffle(localId: Int64) -> Raffle? {
        return raffles.first { $0.localId == localId || $0.cdCam == localId }
    }

    public func addRaffle(_ raffle: Raffle) {
        var newRaffle = raffle
        if newRaffle.localId == 0 {
            newRaffle.localId = Int64(Date().timeIntervalSince1970)
        }
        raffles.insert(newRaffle, at: 0)
    }

    public func updateRaffle(_ raffle: Raffle) {
        if let index = raffles.firstIndex(where: { $0.localId == raffle.localId || $0.cdCam == raffle.cdCam }) {
            raffles[index] = raffle
        }
    }

    public func deleteRaffle(localId: Int64) {
        raffles.removeAll { $0.localId == localId || $0.cdCam == localId }
    }

    public func getTickets(for raffleId: Int64) -> [Ticket] {
        return ticketsMap[raffleId] ?? []
    }

    public func saveTicket(_ ticket: Ticket) {
        var list = ticketsMap[ticket.raffleId] ?? []
        if let index = list.firstIndex(where: { $0.ticketNumber == ticket.ticketNumber }) {
            list[index] = ticket
        } else {
            list.append(ticket)
        }
        ticketsMap[ticket.raffleId] = list
    }
}
