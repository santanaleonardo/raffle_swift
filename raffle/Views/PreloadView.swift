import SwiftUI

public struct PreloadView: View {
    @State private var viewModel = PreloadViewModel()

    public init() {}

    public var body: some View {
        VStack(spacing: 16) {
            if viewModel.isLoading {
                ProgressView("Carregando...")
            } else {
                Text("Tela de Preload")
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
        .navigationTitle("Preload")
        .task {
            await viewModel.loadData()
        }
    }
}

#Preview {
    NavigationStack {
        PreloadView()
    }
}
