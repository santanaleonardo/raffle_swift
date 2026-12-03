import SwiftUI

public struct SellerView: View {
    @State private var sellerName = ""
    @State private var sellerEmail = ""

    public init() {}

    public var body: some View {
        Form {
            Section(header: Text("Add Seller")) {
                TextField("Name", text: $sellerName)
                TextField("Email", text: $sellerEmail)
                    .keyboardType(.emailAddress)
                Button("Register Seller") {
                    print("Seller registered")
                }
            }

            Section(header: Text("Registered Sellers")) {
                Text("Carlos Seller (carlos@email.com)")
            }
        }
        .navigationTitle("Sellers")
    }
}
