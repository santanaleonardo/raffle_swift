import Foundation

public struct Coin: Codable, Hashable {
    public var name: String
    public var code: String
    public var language: String

    public init(name: String, code: String, language: String) {
        self.name = name
        self.code = code
        self.language = language
    }
}

public struct Conf: Codable, Hashable {
    public var token: String

    public init(token: String = Constantes.initToken) {
        self.token = token
    }
}

public struct Filter: Codable, Identifiable, Hashable {
    public var id: Int
    public var name: String
    public var selected: Bool

    public init(id: Int, name: String, selected: Bool = false) {
        self.id = id
        self.name = name
        self.selected = selected
    }
}

public struct Message: Codable, Identifiable, Hashable {
    public var id: Int
    public var par1: String

    public init(id: Int, par1: String = "") {
        self.id = id
        self.par1 = par1
    }
}

public struct RateApp: Codable, Hashable {
    public var lastShowDialog: String
    public var stars: Int

    public init(lastShowDialog: String, stars: Int) {
        self.lastShowDialog = lastShowDialog
        self.stars = stars
    }
}

public struct Question: Codable, Identifiable, Hashable {
    public var id: Int { question }
    public var question: Int
    public var response: Int
    public var selected: Bool

    public init(question: Int, response: Int, selected: Bool = false) {
        self.question = question
        self.response = response
        self.selected = selected
    }
}

public struct LoginInfo: Codable, Hashable {
    public var email: String
    public var senha: String

    enum CodingKeys: String, CodingKey {
        case email
        case senha
    }

    public init(email: String, senha: String) {
        self.email = email
        self.senha = senha
    }
}

public struct PaymentTime: Codable, Identifiable, Hashable {
    public var id: Int
    public var minutes: Int

    public init(id: Int, minutes: Int) {
        self.id = id
        self.minutes = minutes
    }
}

public struct MaxTransRaffle: Codable, Hashable {
    public var cdTrans: Int64
    public var cdCam: Int

    enum CodingKeys: String, CodingKey {
        case cdTrans = "cd_trans"
        case cdCam = "cd_cam"
    }

    public init(cdTrans: Int64 = 0, cdCam: Int = 0) {
        self.cdTrans = cdTrans
        self.cdCam = cdCam
    }
}

public struct TicketAndBuyer: Codable, Hashable {
    public var ticket: Ticket
    public var buyer: Buyer

    public init(ticket: Ticket, buyer: Buyer) {
        self.ticket = ticket
        self.buyer = buyer
    }
}
