import SwiftUI

public struct RaffleView: View {
    @State private var viewModel = RaffleViewModel()

    public init() {}

    public var body: some View {
        VStack(spacing: 16) {
            if viewModel.isLoading {
                ProgressView("Carregando...")
            } else {
                Text("Tela de Raffle")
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
        .navigationTitle("Raffle")
        .task {
            await viewModel.loadData()
        }
    }
}

#Preview {
    NavigationStack {
        RaffleView()
    }
}
