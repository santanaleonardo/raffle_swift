import SwiftUI

public struct HomeView: View {
    @State private var viewModel = HomeViewModel()
    @State private var showCreateRaffle = false
    @State private var selectedRaffleForDetail: Raffle? = nil
    var openDrawer: (() -> Void)? = nil

    public init(openDrawer: (() -> Void)? = nil) {
        self.openDrawer = openDrawer
    }

    public var body: some View {
        NavigationStack {
            ZStack {
                if viewModel.isLoading {
                    ProgressView("Loading raffles...")
                } else if viewModel.raffles.isEmpty {
                    ContentUnavailableView(
                        "No Raffles Found",
                        systemImage: "ticket",
                        description: Text("Tap the '+' button to create your first raffle.")
                    )
                } else {
                    List {
                        ForEach(viewModel.raffles) { raffle in
                            Button {
                                Global.raffle = raffle
                                selectedRaffleForDetail = raffle
                            } label: {
                                VStack(alignment: .leading, spacing: 6) {
                                    HStack {
                                        Text(raffle.name)
                                            .font(.headline)
                                            .foregroundColor(.primary)
                                        Spacer()
                                        Text(String(format: "$%.2f", raffle.ticketPrice))
                                            .font(.subheadline)
                                            .bold()
                                            .foregroundColor(.accentColor)
                                    }
                                    if let desc = raffle.description, !desc.isEmpty {
                                        Text(desc)
                                            .font(.subheadline)
                                            .foregroundColor(.secondary)
                                            .lineLimit(2)
                                    }
                                    HStack {
                                        if let date = raffle.drawDate, !date.isEmpty {
                                            Label("Draw: \(date)", systemImage: "calendar")
                                                .font(.caption)
                                                .foregroundColor(.secondary)
                                        }
                                        Spacer()
                                        Text("\(raffle.amountNumbers) numbers")
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                    }
                                }
                                .padding(.vertical, 4)
                            }
                        }
                        .onDelete { indexSet in
                            for index in indexSet {
                                let raffle = viewModel.raffles[index]
                                viewModel.deleteRaffle(localId: raffle.localId)
                            }
                        }
                    }
                    .refreshable {
                        await viewModel.refresh()
                    }
                }
            }
            .navigationTitle("My Raffles")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        openDrawer?()
                    } label: {
                        Image(systemName: "line.3.horizontal")
                            .font(.title3)
                    }
                }
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        showCreateRaffle = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showCreateRaffle, onDismiss: {
                Task { await viewModel.loadData() }
            }) {
                CreateRaffleView()
            }
            .sheet(item: $selectedRaffleForDetail, onDismiss: {
                Task { await viewModel.loadData() }
            }) { raffle in
                RaffleView(raffle: raffle)
            }
            .task {
                await viewModel.loadData()
            }
        }
    }
}
