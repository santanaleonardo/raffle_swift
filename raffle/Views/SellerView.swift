import SwiftUI

public struct SellerView: View {
    @State private var sellerName = ""
    @State private var sellerEmail = ""

    public init() {}

    public var body: some View {
        Form {
            Section(header: Text("Adicionar Vendedor")) {
                TextField("Nome", text: $sellerName)
                TextField("E-mail", text: $sellerEmail)
                    .keyboardType(.emailAddress)
                Button("Cadastrar Vendedor") {
                    print("Vendedor cadastrado")
                }
            }

            Section(header: Text("Vendedores Cadastrados")) {
                Text("Carlos Vendedor (carlos@email.com)")
            }
        }
        .navigationTitle("Vendedores")
    }
}
