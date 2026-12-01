import SwiftUI

public struct CreateRaffleView: View {
    @State private var viewModel = CreateRaffleViewModel()

    public init() {}

    public var body: some View {
        VStack(spacing: 16) {
            if viewModel.isLoading {
                ProgressView("Carregando...")
            } else {
                Text("Tela de CreateRaffle")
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
        .navigationTitle("CreateRaffle")
        .task {
            await viewModel.loadData()
        }
    }
}

#Preview {
    NavigationStack {
        CreateRaffleView()
    }
}
