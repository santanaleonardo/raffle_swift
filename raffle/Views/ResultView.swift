import SwiftUI

public struct ResultView: View {
    @State private var viewModel = ResultViewModel()

    public init() {}

    public var body: some View {
        VStack(spacing: 16) {
            if viewModel.isLoading {
                ProgressView("Carregando...")
            } else {
                Text("Tela de Result")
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
        .navigationTitle("Result")
        .task {
            await viewModel.loadData()
        }
    }
}

#Preview {
    NavigationStack {
        ResultView()
    }
}
