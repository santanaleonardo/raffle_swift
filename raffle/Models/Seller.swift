import Foundation

public struct Seller: Codable, Identifiable, Hashable {
    public var id: String { "\(cdUsu)_\(cdCam)" }

    public var cdUsu: Int64
    public var cdCam: Int64
    public var raffleId: Int64
    public var nome: String
    public var logged: Bool
    public var error: String?
    public var email: String?
    public var traceOn: Int

    enum CodingKeys: String, CodingKey {
        case cdUsu = "cd_usu"
        case cdCam = "cd_cam"
        case raffleId = "raffle_id"
        case nome
        case logged = "desmarcar"
        case error
        case email
        case traceOn = "trace_on"
    }

    public init(
        cdUsu: Int64 = 0,
        cdCam: Int64 = 0,
        raffleId: Int64 = 0,
        nome: String = "",
        logged: Bool = true,
        error: String? = nil,
        email: String? = nil,
        traceOn: Int = 0
    ) {
        self.cdUsu = cdUsu
        self.cdCam = cdCam
        self.raffleId = raffleId
        self.nome = nome
        self.logged = logged
        self.error = error
        self.email = email
        self.traceOn = traceOn
    }
}
