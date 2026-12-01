import Foundation

public struct Ranking: Codable, Identifiable, Hashable {
    public var id: String { "\(cdUsu)_\(name)" }

    public var name: String
    public var email: String?
    public var phoneNumber: String
    public var cdUsu: Int64
    public var qtdTickets: Int

    enum CodingKeys: String, CodingKey {
        case name
        case email
        case phoneNumber = "phone_number"
        case cdUsu = "cd_usu"
        case qtdTickets = "qtd_tickets"
    }

    public init(
        name: String = "",
        email: String? = "",
        phoneNumber: String = "",
        cdUsu: Int64 = 0,
        qtdTickets: Int = 0
    ) {
        self.name = name
        self.email = email
        self.phoneNumber = phoneNumber
        self.cdUsu = cdUsu
        self.qtdTickets = qtdTickets
    }
}
