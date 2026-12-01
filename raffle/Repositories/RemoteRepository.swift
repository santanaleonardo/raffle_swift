import Foundation

public class RemoteRepository {
    public static let shared = RemoteRepository()
    private let api = ApiService.shared

    private init() {}

    public func login(token: String, loginInfo: LoginInfo) async throws -> User {
        let body = try JSONEncoder().encode(loginInfo)
        return try await api.request(endpoint: "api/user/login", method: "POST", headers: ["Authorization": token], body: body)
    }

    public func createAccount(token: String, user: User) async throws -> User {
        let body = try JSONEncoder().encode(user)
        return try await api.request(endpoint: "api/user", method: "POST", headers: ["Authorization": token], body: body)
    }

    public func updateAccount(token: String, user: User) async throws -> User {
        let body = try JSONEncoder().encode(user)
        return try await api.request(endpoint: "api/user", method: "PUT", headers: ["Authorization": token], body: body)
    }

    public func getRaffle(token: String, cdTrans: Int64 = 0, traceOn: Int = 0) async throws -> Raffle {
        let endpoint = "api/campanha?cd_trans=\(cdTrans)&trace_on=\(traceOn)"
        return try await api.request(endpoint: endpoint, method: "GET", headers: ["Authorization": token])
    }

    public func getRaffles(token: String, trans: String, traceOn: Int = 0) async throws -> [Raffle] {
        let endpoint = "api/campanhas?trans=\(trans)&trace_on=\(traceOn)"
        return try await api.request(endpoint: endpoint, method: "GET", headers: ["Authorization": token])
    }

    public func saveTickets(token: String, bodyRequest: BodyTicketsRequest) async throws -> Raffle {
        let body = try JSONEncoder().encode(bodyRequest)
        return try await api.request(endpoint: "api/tickets", method: "POST", headers: ["Authorization": token], body: body)
    }
}
