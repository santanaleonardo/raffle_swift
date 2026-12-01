import SwiftUI

public struct ExportView: View {
    @State private var viewModel = ExportViewModel()

    public init() {}

    public var body: some View {
        VStack(spacing: 16) {
            if viewModel.isLoading {
                ProgressView("Carregando...")
            } else {
                Text("Tela de Export")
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
        .navigationTitle("Export")
        .task {
            await viewModel.loadData()
        }
    }
}

#Preview {
    NavigationStack {
        ExportView()
    }
}
