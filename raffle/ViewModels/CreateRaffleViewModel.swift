import Foundation
import Observation

@Observable
public class CreateRaffleViewModel {
    public var name: String = ""
    public var description: String = ""
    public var amountNumbers: Int = 100
    public var ticketPrice: Double = 10.0
    public var drawDate: String = "2026-12-31"
    public var pixKey: String = ""
    public var isLoading: Bool = false
    public var errorMessage: String? = nil
    public var successMessage: String? = nil

    public init() {}

    public func saveRaffle(completion: @escaping (Bool) -> Void) {
        errorMessage = nil
        successMessage = nil

        guard !name.isEmpty else {
            errorMessage = String(localized: "Raffle name is required.")
            completion(false)
            return
        }
        guard amountNumbers > 0 else {
            errorMessage = String(localized: "Amount of numbers must be greater than zero.")
            completion(false)
            return
        }

        isLoading = true
        let newRaffle = Raffle(
            localId: Int64(Date().timeIntervalSince1970),
            cdCam: Int64(Int.random(in: 1000...9999)),
            name: name,
            amountNumbers: amountNumbers,
            drawDate: drawDate,
            ticketPrice: ticketPrice,
            pixKey: pixKey,
            drawnNumbers: 0,
            sync: false,
            stCam: Constantes.stCamOffline,
            description: description
        )

        LocalRepository.shared.addRaffle(newRaffle)
        isLoading = false
        successMessage = String(localized: "Raffle created successfully!")
        completion(true)
    }
}
