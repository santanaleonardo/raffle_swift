import SwiftUI

public struct AccountView: View {
    @State private var viewModel = AccountViewModel()

    public init() {}a

    public var body: some View {
        VStack(spacing: 16) {
            if viewModel.isLoading {
                ProgressView("Carregando...")
            } else {
                Text("Tela de Account")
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
        .navigationTitle("Account")
        .task {
            await viewModel.loadData()
        }
    }
}

#Preview {
    NavigationStack {
        AccountView()
    }
}
