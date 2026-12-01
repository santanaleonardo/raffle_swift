import SwiftUI

public struct QuestionsView: View {
    @State private var viewModel = QuestionsViewModel()

    public init() {}

    public var body: some View {
        VStack(spacing: 16) {
            if viewModel.isLoading {
                ProgressView("Carregando...")
            } else {
                Text("Tela de Questions")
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
        .navigationTitle("Questions")
        .task {
            await viewModel.loadData()
        }
    }
}

#Preview {
    NavigationStack {
        QuestionsView()
    }
}
