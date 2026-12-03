import SwiftUI

public struct ShareRaffleView: View {
    @State private var viewModel = ShareRaffleViewModel()

    public init() {}

    public var body: some View {
        VStack(spacing: 16) {
            if viewModel.isLoading {
                ProgressView("Loading...")
            } else {
                Text("Share Raffle")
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
        .navigationTitle("Share Raffle")
        .task {
            await viewModel.loadData()
        }
    }
}

#Preview {
    NavigationStack {
        ShareRaffleView()
    }
}
