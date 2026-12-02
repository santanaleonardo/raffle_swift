import SwiftUI

public struct HomeView: View {
    @State private var viewModel = HomeViewModel()
    @State private var showCreateRaffle = false

    public init() {}

    public var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                Picker("Filtro", selection: $viewModel.selectedFilterIndex) {
                    Text("Todas").tag(0)
                    Text("Ativas").tag(1)
                    Text("Finalizadas").tag(2)
                }
                .pickerStyle(.segmented)
                .padding()

                if viewModel.isLoading {
                    Spacer()
                    ProgressView("Carregando rifas...")
                    Spacer()
                } else if viewModel.filteredRaffles.isEmpty {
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
                        ForEach(viewModel.filteredRaffles) { raffle in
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
            .navigationTitle("Minhas Rifas")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    NavigationLink(destination: AccountView()) {
                        Image(systemName: "person.circle")
                            .font(.title3)
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showCreateRaffle = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                            .foregroundStyle(.blue)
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
