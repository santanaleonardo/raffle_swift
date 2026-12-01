import Foundation

public struct User: Codable, Identifiable, Hashable {
    public var id: Int64 { cdUsu }

    public var cdUsu: Int64
    public var stUsu: Int
    public var nome: String
    public var email: String
    public var token: String
    public var linkPhoto: String?
    public var language: String
    public var countryCode: String?
    public var ddi: String?
    public var ddd: String?
    public var phoneNumber: String?
    public var logged: Bool
    public var orderId: String?

    public var password: String?
    public var newEmail: String?
    public var newPassword: String?
    public var traceOn: Bool

    enum CodingKeys: String, CodingKey {
        case cdUsu = "cd_usu"
        case stUsu = "st_usu"
        case nome
        case email
        case token
        case linkPhoto = "link_photo"
        case language = "lingua"
        case countryCode = "country_code"
        case ddi
        case ddd
        case phoneNumber = "phone_number"
        case logged
        case orderId = "order_id"
        case password = "senha"
        case newEmail = "novoEmail"
        case newPassword = "novaSenha"
        case traceOn = "trace_on"
    }

    public init(
        cdUsu: Int64 = 0,
        stUsu: Int = -1,
        nome: String = "",
        email: String = "",
        token: String = "",
        linkPhoto: String? = "",
        language: String = "",
        countryCode: String? = "",
        ddi: String? = "",
        ddd: String? = "",
        phoneNumber: String? = "",
        logged: Bool = false,
        orderId: String? = "",
        password: String? = "",
        newEmail: String? = "",
        newPassword: String? = "",
        traceOn: Bool = false
    ) {
        self.cdUsu = cdUsu
        self.stUsu = stUsu
        self.nome = nome
        self.email = email
        self.token = token
        self.linkPhoto = linkPhoto
        self.language = language
        self.countryCode = countryCode
        self.ddi = ddi
        self.ddd = ddd
        self.phoneNumber = phoneNumber
        self.logged = logged
        self.orderId = orderId
        self.password = password
        self.newEmail = newEmail
        self.newPassword = newPassword
        self.traceOn = traceOn
    }

    public var isLogged: Bool {
        return cdUsu > 0
    }
}
