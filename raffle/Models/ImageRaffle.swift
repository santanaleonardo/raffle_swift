import Foundation

public struct ImageRaffle: Codable, Identifiable, Hashable {
    public var id: Int64
    public var cdImg: Int64
    public var linkImg: String?
    public var cdCam: Int64
    public var raffleId: Int64
    public var uri: String

    enum CodingKeys: String, CodingKey {
        case id
        case cdImg = "cd_img"
        case linkImg = "link_img"
        case cdCam = "cd_cam"
        case raffleId = "raffle_id"
        case uri
    }

    public init(
        id: Int64 = 0,
        cdImg: Int64 = 0,
        linkImg: String? = "",
        cdCam: Int64 = 0,
        raffleId: Int64 = 0,
        uri: String = ""
    ) {
        self.id = id
        self.cdImg = cdImg
        self.linkImg = linkImg
        self.cdCam = cdCam
        self.raffleId = raffleId
        self.uri = uri
    }
}
