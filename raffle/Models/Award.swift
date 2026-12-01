import Foundation

public struct Award: Codable, Identifiable, Hashable {
    public var id: Int64
    public var raffleId: Int64
    public var name: String
    public var position: Int
    public var sync: Bool

    public init(
        id: Int64 = 0,
        raffleId: Int64 = 0,
        name: String = "",
        position: Int = 1,
        sync: Bool = false
    ) {
        self.id = id
        self.raffleId = raffleId
        self.name = name
        self.position = position
        self.sync = sync
    }

    enum CodingKeys: String, CodingKey {
        case id
        case raffleId = "raffle_id"
        case name
        case position
        case sync
    }
}
