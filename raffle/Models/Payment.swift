import Foundation

public struct Payment: Codable, Identifiable, Hashable {
    public var id: Int64
    public var cdPag: Int64
    public var value: Double
    public var cdCam: Int64
    public var cdTkt: Int64
    public var qrCode: String?
    public var url: String?
    public var stPag: Int
    public var tpPag: Int
    public var amountNumbers: Int
    public var ticketPrice: Double
    public var expiration: String?
    public var error: String?
    public var currency: String?
    public var countryCode: String?
    public var clientSecret: String?
    public var publishKey: String?

    enum CodingKeys: String, CodingKey {
        case id
        case cdPag = "cd_pag"
        case value
        case cdCam = "cd_cam"
        case cdTkt = "cd_tkt"
        case qrCode = "qr_code"
        case url
        case stPag = "st_pag"
        case tpPag = "tp_pag"
        case amountNumbers = "amount_numbers"
        case ticketPrice = "ticket_price"
        case expiration = "date_of_expiration"
        case error
        case currency
        case countryCode = "country_code"
        case clientSecret = "client_secret"
        case publishKey = "publish_key"
    }

    public init(
        id: Int64 = 0,
        cdPag: Int64 = 0,
        value: Double = 0.0,
        cdCam: Int64 = 0,
        cdTkt: Int64 = 0,
        qrCode: String? = "",
        url: String? = "",
        stPag: Int = 0,
        tpPag: Int = 0,
        amountNumbers: Int = 0,
        ticketPrice: Double = 0.0,
        expiration: String? = "",
        error: String? = nil,
        currency: String? = nil,
        countryCode: String? = nil,
        clientSecret: String? = nil,
        publishKey: String? = nil
    ) {
        self.id = id
        self.cdPag = cdPag
        self.value = value
        self.cdCam = cdCam
        self.cdTkt = cdTkt
        self.qrCode = qrCode
        self.url = url
        self.stPag = stPag
        self.tpPag = tpPag
        self.amountNumbers = amountNumbers
        self.ticketPrice = ticketPrice
        self.expiration = expiration
        self.error = error
        self.currency = currency
        self.countryCode = countryCode
        self.clientSecret = clientSecret
        self.publishKey = publishKey
    }

    public var isValid: Bool {
        return cdPag != 0
    }
}
