import Foundation

public struct Buyer: Codable, Identifiable, Hashable {
    public var id: Int64
    public var cdCom: Int64
    public var name: String
    public var countryCode: String?
    public var ddi: String?
    public var ddd: String?
    public var phoneNumber: String?
    public var email: String?
    public var address: String?

    enum CodingKeys: String, CodingKey {
        case id = "id_com"
        case cdCom = "cd_com"
        case name
        case countryCode = "country_code"
        case ddi
        case ddd
        case phoneNumber = "phone_number"
        case email
        case address
    }

    public init(
        id: Int64 = 0,
        cdCom: Int64 = 0,
        name: String = "",
        countryCode: String? = "",
        ddi: String? = "",
        ddd: String? = "",
        phoneNumber: String? = "",
        email: String? = "",
        address: String? = ""
    ) {
        self.id = id
        self.cdCom = cdCom
        self.name = name
        self.countryCode = countryCode
        self.ddi = ddi
        self.ddd = ddd
        self.phoneNumber = phoneNumber
        self.email = email
        self.address = address
    }
}
