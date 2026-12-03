import SwiftUI

public struct RankingView: View {
    @State private var viewModel = RankingViewModel()
    @Environment(\.dismiss) private var dismiss

    public init() {}

    public var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading {
                    ProgressView("Loading ranking...")
                } else if viewModel.ranking.isEmpty {
                    ContentUnavailableView("No Buyers Yet", systemImage: "trophy", description: Text("Buyers ranking will appear here once tickets are sold."))
                } else {
                    List {
                        ForEach(viewModel.ranking) { rank in
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(rank.name.isEmpty ? "Anonymous Buyer" : rank.name)
                                        .font(.headline)
                                    if !rank.phoneNumber.isEmpty {
                                        Text(rank.phoneNumber)
                                            .font(.subheadline)
                                            .foregroundColor(.secondary)
                                    }
                                }
                                Spacer()
                                VStack(alignment: .trailing, spacing: 4) {
                                    Text("\(rank.qtdTickets) tickets")
                                        .font(.bold(.body)())
                                        .foregroundColor(.accentColor)
                                }
                            }
                            .padding(.vertical, 4)
                        }
                    }
                }
            }
            .navigationTitle("Buyer Ranking")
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
