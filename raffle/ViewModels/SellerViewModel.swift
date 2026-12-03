import Foundation
import Observation

@Observable
public class SellerViewModel {
    public var raffle: Raffle = Raffle()
    public var ranking: [Ranking] = []
    public var createDialog: Bool = false
    public var email: String = ""
    public var errorEmail: String? = nil
    public var isLoading: Bool = false
    public var successMessage: String? = nil
    public var deleteRanking: Ranking? = nil

    public init() {}

    public func loadData() {
        if let currentRaffle = Global.raffle {
            raffle = currentRaffle
        }
        ranking = [
            Ranking(name: "Seller One", email: "seller1@example.com", phoneNumber: "+111222333", cdUsu: 101, qtdTickets: 10),
            Ranking(name: "Seller Two", email: "seller2@example.com", phoneNumber: "+444555666", cdUsu: 102, qtdTickets: 5)
        ]
    }

    public func createSeller() async {
        errorEmail = nil
        successMessage = nil

        guard !email.isEmpty, Aux.isValidEmail(email) else {
            errorEmail = "Please enter a valid e-mail address."
            return
        }

        isLoading = true
        do {
            let newRanking = Ranking(name: email.components(separatedBy: "@").first ?? "Seller", email: email, phoneNumber: "", cdUsu: Int64(Date().timeIntervalSince1970), qtdTickets: 0)
            ranking.append(newRanking)
            createDialog = false
            email = ""
            successMessage = "Seller added successfully!"
        } catch {
            errorEmail = "Failed to add seller: \(error.localizedDescription)"
        }
        isLoading = false
    }

    public func deleteSeller() async {
        guard let deleteTarget = deleteRanking else { return }
        isLoading = true
        ranking.removeAll { $0.cdUsu == deleteTarget.cdUsu }
        deleteRanking = nil
        successMessage = "Seller removed successfully."
        isLoading = false
    }
}
