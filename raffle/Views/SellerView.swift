import SwiftUI

public struct SellerView: View {
    @State private var viewModel = SellerViewModel()

    public init() {}

    public var body: some View {
        VStack(spacing: 16) {
            if viewModel.isLoading {
                ProgressView("Carregando...")
            } else {
                Text("Tela de Seller")
                    .font(.title2)
                    .bold()

                if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundStyle(.red)
                        .font(.caption)
                }
            }
        }
        .padding()
        .navigationTitle("Seller")
        .task {
            await viewModel.loadData()
        }
    }
}

#Preview {
    NavigationStack {
        SellerView()
    }
}
