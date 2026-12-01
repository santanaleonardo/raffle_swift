import Foundation

public struct Ticket: Codable, Identifiable, Hashable {
    public var id: String { id2 > 0 ? "\(id2)" : "\(ticketNumber)_\(raffleId)" }

    public var id2: Int64
    public var ticketNumber: Int
    public var cdTkt: Int64
    public var sync: Bool
    public var raffleId: Int64
    public var annotation: String?
    public var paid: Bool
    public var idCom: Int64
    public var cdCom: Int64
    public var stPag: Int
    public var cdTrans: Int
    public var url: String?
    public var qrCode: String?
    public var buyer: Buyer
    public var checked: Bool
    public var deleted: Bool
    public var name: String
    public var phoneNumber: String
    public var email: String
    public var address: String
    public var cdUsu: Int64
    public var seller: String

    enum CodingKeys: String, CodingKey {
        case id2
        case ticketNumber = "ticket_number"
        case cdTkt = "cd_tkt"
        case sync
        case raffleId = "raffle_id"
        case annotation
        case paid
        case idCom = "id_com"
        case cdCom = "cd_com"
        case stPag = "st_pag"
        case cdTrans = "cd_trans"
        case url
        case qrCode = "qr_code"
        case buyer
        case checked
        case deleted
        case name
        case phoneNumber = "phone_number"
        case email
        case address
        case cdUsu = "cd_usu"
        case seller
    }

    public init(
        id2: Int64 = 0,
        ticketNumber: Int = 0,
        cdTkt: Int64 = 0,
        sync: Bool = false,
        raffleId: Int64 = 0,
        annotation: String? = "",
        paid: Bool = false,
        idCom: Int64 = 0,
        cdCom: Int64 = 0,
        stPag: Int = 0,
        cdTrans: Int = 0,
        url: String? = "",
        qrCode: String? = "",
        buyer: Buyer = Buyer(),
        checked: Bool = false,
        deleted: Bool = false,
        name: String = "",
        phoneNumber: String = "",
        email: String = "",
        address: String = "",
        cdUsu: Int64 = 0,
        seller: String = ""
    ) {
        self.id2 = id2
        self.ticketNumber = ticketNumber
        self.cdTkt = cdTkt
        self.sync = sync
        self.raffleId = raffleId
        self.annotation = annotation
        self.paid = paid
        self.idCom = idCom
        self.cdCom = cdCom
        self.stPag = stPag
        self.cdTrans = cdTrans
        self.url = url
        self.qrCode = qrCode
        self.buyer = buyer
        self.checked = checked
        self.deleted = deleted
        self.name = name
        self.phoneNumber = phoneNumber
        self.email = email
        self.address = address
        self.cdUsu = cdUsu
        self.seller = seller
    }

    public var isReserved: Bool {
        return !buyer.name.isEmpty
    }
}
