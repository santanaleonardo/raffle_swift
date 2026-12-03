import SwiftUI

public struct ResultView: View {
    @State private var viewModel = ResultViewModel()
    @Environment(\.dismiss) private var dismiss

    public init() {}

    public var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                if viewModel.isLoading {
                    ProgressView()
                } else {
                    List {
                        Section("Draw Winners") {
                            if viewModel.winners.isEmpty {
                                Text("No winners drawn yet.")
                                    .foregroundColor(.secondary)
                            } else {
                                ForEach(viewModel.winners) { winner in
                                    HStack {
                                        VStack(alignment: .leading, spacing: 4) {
                                            Text("Position #\(winner.position)")
                                                .font(.headline)
                                            Text(winner.buyerName.isEmpty ? "Winner" : winner.buyerName)
                                                .font(.subheadline)
                                                .foregroundColor(.secondary)
                                        }
                                        Spacer()
                                        Text("Ticket #\(winner.ticketNumber)")
                                            .font(.bold(.body)())
                                            .foregroundColor(.accentColor)
                                    }
                                }
                            }
                        }
                    }

                    Button {
                        viewModel.drawWinners()
                    } label: {
                        Text("Perform Draw")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.accentColor)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 20)
                }
            }
            .navigationTitle("Raffle Results")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Close") {
                        dismiss()
                    }
                }
            }
            .onAppear {
                viewModel.loadData()
            }
        }
    }
}
