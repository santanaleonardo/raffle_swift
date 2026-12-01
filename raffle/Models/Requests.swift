import Foundation

public struct BodyRaffleRequest: Codable {
    public var cdTrans: Int64
    public var traceOn: Int
    public var raffle: Raffle

    enum CodingKeys: String, CodingKey {
        case cdTrans = "cd_trans"
        case traceOn = "trace_on"
        case raffle = "campanha"
    }

    public init(cdTrans: Int64 = 0, traceOn: Int = 0, raffle: Raffle = Raffle()) {
        self.cdTrans = cdTrans
        self.traceOn = traceOn
        self.raffle = raffle
    }
}

public struct BodyPaymentRequest: Codable {
    public var traceOn: Int
    public var payment: Payment

    enum CodingKeys: String, CodingKey {
        case traceOn = "trace_on"
        case payment = "pagamento"
    }

    public init(traceOn: Int = 0, payment: Payment = Payment()) {
        self.traceOn = traceOn
        self.payment = payment
    }
}

public struct BodyTicketsRequest: Codable {
    public var traceOn: Int
    public var tickets: [Ticket]

    enum CodingKeys: String, CodingKey {
        case traceOn = "trace_on"
        case tickets
    }

    public init(traceOn: Int = 0, tickets: [Ticket] = []) {
        self.traceOn = traceOn
        self.tickets = tickets
    }
}

public struct BodyTokenFcmRequest: Codable {
    public var token: String

    public init(token: String = "") {
        self.token = token
    }
}
