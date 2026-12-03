import SwiftUI

public struct CreateRaffleView: View {
    @State private var viewModel = CreateRaffleViewModel()

    public init() {}

    public var body: some View {
        VStack(spacing: 16) {
            if viewModel.isLoading {
                ProgressView("Loading...")
            } else {
                Text("Create Raffle Screen")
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
        .navigationTitle("Create Raffle")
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
