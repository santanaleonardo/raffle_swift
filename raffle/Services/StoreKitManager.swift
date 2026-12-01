import Combine
import Foundation
import StoreKit

@MainActor
public class StoreKitManager: ObservableObject {
    public static let shared = StoreKitManager()

    @Published public private(set) var products: [Product] = []
    @Published public private(set) var purchasedProductIDs = Set<String>()

    private init() {}

    public func fetchProducts(productIDs: [String]) async {
        do {
            products = try await Product.products(for: productIDs)
        } catch {
            print("Failed product fetch: \(error)")
        }
    }

    public func purchase(_ product: Product) async throws -> Transaction? {
        let result = try await product.purchase()
        switch result {
        case .success(let verification):
            switch verification {
            case .verified(let transaction):
                await transaction.finish()
                purchasedProductIDs.insert(transaction.productID)
                return transaction
            case .unverified(_, let error):
                throw error
            }
        case .userCancelled, .pending:
            return nil
        @unknown default:
            return nil
        }
    }
}
