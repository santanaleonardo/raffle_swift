import SwiftUI

public struct RankingView: View {
    @State private var viewModel = RankingViewModel()

    public init() {}

    public var body: some View {
        VStack(spacing: 16) {
            if viewModel.isLoading {
                ProgressView("Carregando...")
            } else {
                Text("Tela de Ranking")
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
        .navigationTitle("Ranking")
        .task {
            await viewModel.loadData()
        }
    }
}

#Preview {
    NavigationStack {
        RankingView()
    }
}
