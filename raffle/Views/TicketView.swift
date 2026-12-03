import SwiftUI

public struct TicketView: View {
    @State private var viewModel = TicketViewModel()

    public init() {}

    public var body: some View {
        VStack(spacing: 16) {
            if viewModel.isLoading {
                ProgressView("Loading...")
            } else {
                Text("Tickets")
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
        .navigationTitle("Tickets")
        .task {
            await viewModel.loadData()
        }
    }
}

#Preview {
    NavigationStack {
        TicketView()
    }
}
