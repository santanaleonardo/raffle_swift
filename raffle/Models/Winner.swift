import Foundation

public struct Winner: Codable, Identifiable, Hashable {
    public var id: Int64
    public var ticketNumber: Int
    public var raffleId: Int64
    public var position: Int
    public var sync: Bool

    enum CodingKeys: String, CodingKey {
        case id
        case ticketNumber = "ticket_number"
        case raffleId = "raffle_id"
        case position
        case sync
    }

    public init(
        id: Int64 = 0,
        ticketNumber: Int = 0,
        raffleId: Int64 = 0,
        position: Int = 1,
        sync: Bool = false
    ) {
        self.id = id
        self.ticketNumber = ticketNumber
        self.raffleId = raffleId
        self.position = position
        self.sync = sync
    }
}
