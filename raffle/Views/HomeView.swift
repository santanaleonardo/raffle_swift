import SwiftUI

public struct HomeView: View {
    @State private var viewModel = HomeViewModel()
    @State private var showCreateRaffle = false
    var openDrawer: (() -> Void)? = nil

    public init(openDrawer: (() -> Void)? = nil) {
        self.openDrawer = openDrawer
    }

    public var body: some View {
        NavigationStack {
            ZStack(alignment: .bottomTrailing) {
                VStack(spacing: 0) {
                    if viewModel.isLoading {
                        Spacer()
                        ProgressView("Carregando rifas...")
                        Spacer()
                    } else if viewModel.raffles.isEmpty {
                        Spacer()
                        VStack(spacing: 12) {
                            Image(systemName: "ticket.fill")
                                .font(.system(size: 60))
                                .foregroundStyle(.gray.opacity(0.5))
                            Text("Nenhuma rifa encontrada")
                                .font(.headline)
                                .foregroundStyle(.secondary)
                            Text("Toque no botão + para criar sua primeira rifa.")
                                .font(.subheadline)
                                .foregroundStyle(.tertiary)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal)
                        }
                        Spacer()
                    } else {
                        List {
                            ForEach(viewModel.raffles) { raffle in
                                NavigationLink(destination: RaffleView()) {
                                    RaffleCardRow(raffle: raffle)
                                }
                            }
                        }
                        .listStyle(.insetGrouped)
                        .refreshable {
                            await viewModel.loadRaffles()
                        }
                    }
                }

                // Floating Action Button (+)
                Button {
                    showCreateRaffle = true
                } label: {
                    Image(systemName: "plus")
                        .font(.title.bold())
                        .tint(.white)
                        .padding()
                        .background(Color.blue)
                        .clipShape(Circle())
                        .shadow(radius: 4)
                }
                .padding()
            }
            .navigationTitle("Raffle")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        openDrawer?()
                    } label: {
                        Image(systemName: "line.3.horizontal")
                            .font(.title3)
                    }
                }
            }
            .sheet(isPresented: $showCreateRaffle) {
                NavigationStack {
                    CreateRaffleView()
                }
            }
        }
        .task {
            await viewModel.loadRaffles()
        }
    }
}

struct RaffleCardRow: View {
    let raffle: Raffle

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(raffle.name)
                    .font(.headline)
                    .bold()
                Spacer()
                StatusBadge(stCam: raffle.stCam)
            }

            if let desc = raffle.description, !desc.isEmpty {
                Text(desc)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
            }

            HStack {
                Label("\(raffle.amountNumbers) bilhetes", systemImage: "number")
                    .font(.caption)
                    .foregroundStyle(.secondary)

                Spacer()

                Text(raffle.formatTicketPrice())
                    .font(.callout)
                    .bold()
                    .foregroundStyle(.green)
            }
        }
        .padding(.vertical, 4)
    }
}

struct StatusBadge: View {
    let stCam: Int

    var body: some View {
        Text(stCam == 1 ? "Ativa" : "Finalizada")
            .font(.caption2)
            .bold()
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(stCam == 1 ? Color.blue.opacity(0.15) : Color.gray.opacity(0.15))
            .foregroundStyle(stCam == 1 ? Color.blue : Color.gray)
            .clipShape(Capsule())
    }
}

#Preview {
    HomeView()
}
