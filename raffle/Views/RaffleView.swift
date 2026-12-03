import SwiftUI

public struct RaffleView: View {
    @State private var viewModel: RaffleViewModel
    @Environment(\.dismiss) var dismiss

    private let columns = [
        GridItem(.adaptive(minimum: 55), spacing: 8)
    ]

    public init(raffle: Raffle? = nil) {
        _viewModel = State(initialValue: RaffleViewModel(raffle: raffle))
    }

    public var body: some View {
        ZStack(alignment: .bottom) {
            VStack(spacing: 0) {
                if viewModel.isLoading {
                    Spacer()
                    ProgressView("Loading Raffle...")
                    Spacer()
                } else if let raffle = viewModel.raffle {
                    // Header Summary
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(raffle.name)
                                    .font(.title2)
                                    .bold()
                                if let desc = raffle.description, !desc.isEmpty {
                                    Text(desc)
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                }
                            }
                            Spacer()
                            StatusBadge(stCam: raffle.stCam)
                        }

                        HStack {
                            Label("\(raffle.amountNumbers) tickets", systemImage: "ticket")
                                .font(.caption)
                                .foregroundStyle(.secondary)

                            Spacer()

                            Text(raffle.formatTicketPrice())
                                .font(.headline)
                                .foregroundStyle(.green)
                        }
                    }
                    .padding()
                    .background(Color(.systemGroupedBackground))

                    // Filter & Search Bar
                    VStack(spacing: 10) {
                        HStack {
                            Image(systemName: "magnifyingglass")
                                .foregroundStyle(.secondary)
                            TextField("Search ticket number...", text: $viewModel.searchText)
                                .keyboardType(.numberPad)
                            if !viewModel.searchText.isEmpty {
                                Button {
                                    viewModel.searchText = ""
                                } label: {
                                    Image(systemName: "xmark.circle.fill")
                                        .foregroundStyle(.gray)
                                }
                            }
                        }
                        .padding(10)
                        .background(Color(.systemGray6))
                        .cornerRadius(10)

                        Picker("Filter", selection: $viewModel.selectedFilterIndex) {
                            Text("All").tag(0)
                            Text("Available").tag(1)
                            Text("Reserved").tag(2)
                            Text("Paid").tag(3)
                        }
                        .pickerStyle(.segmented)
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 8)

                    // Ticket Grid
                    ScrollView {
                        LazyVGrid(columns: columns, spacing: 8) {
                            ForEach(viewModel.filteredTickets) { ticket in
                                TicketGridCell(
                                    ticket: ticket,
                                    isSelected: viewModel.selectedTicketNumbers.contains(ticket.ticketNumber),
                                    onTap: {
                                        viewModel.toggleTicketSelection(ticket.ticketNumber)
                                    }
                                )
                            }
                        }
                        .padding()
                        .padding(.bottom, viewModel.selectedTicketNumbers.isEmpty ? 20 : 80)
                    }
                } else {
                    Spacer()
                    Text("No Raffle selected")
                        .font(.headline)
                        .foregroundStyle(.secondary)
                    Spacer()
                }
            }

            // Bottom Action Bar when tickets are selected
            if !viewModel.selectedTicketNumbers.isEmpty {
                VStack(spacing: 12) {
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("\(viewModel.selectedTicketNumbers.count) ticket(s) selected")
                                .font(.subheadline)
                                .bold()
                            Text(String(format: "$%.2f", viewModel.totalPrice))
                                .font(.headline)
                                .foregroundStyle(.green)
                        }

                        Spacer()

                        Button {
                            viewModel.selectRandomTickets(count: 1)
                        } label: {
                            Label("Random", systemImage: "dice")
                                .font(.caption)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 6)
                                .background(Color.purple.opacity(0.15))
                                .foregroundStyle(.purple)
                                .cornerRadius(8)
                        }

                        Button {
                            viewModel.showReservationSheet = true
                        } label: {
                            Text("Reserve")
                                .font(.headline)
                                .padding(.horizontal, 20)
                                .padding(.vertical, 10)
                                .background(Color.blue)
                                .foregroundStyle(.white)
                                .cornerRadius(10)
                        }
                    }
                    .padding()
                    .background(.thinMaterial)
                    .shadow(radius: 4)
                }
                .transition(.move(edge: .bottom))
            }
        }
        .navigationTitle("Raffle Details")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $viewModel.showReservationSheet) {
            NavigationStack {
                ReserveTicketsSheet(viewModel: viewModel)
            }
        }
        .task {
            await viewModel.loadData()
        }
    }
}

struct StatusBadge: View {
    let stCam: Int

    var body: some View {
        Text(stCam == 1 ? "Active" : "Finished")
            .font(.caption2)
            .bold()
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(stCam == 1 ? Color.blue.opacity(0.15) : Color.gray.opacity(0.15))
            .foregroundStyle(stCam == 1 ? Color.blue : Color.gray)
            .clipShape(Capsule())
    }
}

struct TicketGridCell: View {
    let ticket: Ticket
    let isSelected: Bool
    let onTap: () -> Void

    var backgroundColor: Color {
        if isSelected {
            return Color.blue
        }
        switch ticket.stPag {
        case 2:
            return Color.green.opacity(0.8) // Paid
        case 1:
            return Color.orange.opacity(0.8) // Reserved
        default:
            return Color(.systemGray5) // Available
        }
    }

    var textColor: Color {
        if isSelected || ticket.stPag > 0 {
            return .white
        }
        return .primary
    }

    var body: some View {
        Button(action: onTap) {
            Text(String(format: "%02d", ticket.ticketNumber))
                .font(.subheadline)
                .bold()
                .frame(maxWidth: .infinity, minHeight: 45)
                .background(backgroundColor)
                .foregroundStyle(textColor)
                .cornerRadius(8)
        }
    }
}

struct ReserveTicketsSheet: View {
    @Bindable var viewModel: RaffleViewModel
    @Environment(\.dismiss) var dismiss

    var body: some View {
        Form {
            Section("Selected Tickets") {
                HStack {
                    Text("Total Numbers:")
                    Spacer()
                    Text("\(viewModel.selectedTicketNumbers.count)")
                        .bold()
                }
                HStack {
                    Text("Total Price:")
                    Spacer()
                    Text(String(format: "$%.2f", viewModel.totalPrice))
                        .bold()
                        .foregroundStyle(.green)
                }
            }

            Section("Buyer Information") {
                TextField("Full Name *", text: $viewModel.buyerName)
                TextField("Email", text: $viewModel.buyerEmail)
                    .keyboardType(.emailAddress)
                    .autocapitalization(.none)
                TextField("Phone / WhatsApp", text: $viewModel.buyerPhone)
                    .keyboardType(.phonePad)
                TextField("Address", text: $viewModel.buyerAddress)
            }

            Section("Payment Status") {
                Toggle("Mark as Paid", isOn: $viewModel.isPaid)
            }

            if let err = viewModel.errorMessage {
                Section {
                    Text(err)
                        .font(.caption)
                        .foregroundStyle(.red)
                }
            }

            Section {
                Button {
                    Task {
                        await viewModel.reserveSelectedTickets()
                    }
                } label: {
                    if viewModel.isSaving {
                        ProgressView()
                            .frame(maxWidth: .infinity)
                    } else {
                        Text("Confirm Reservation")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 4)
                    }
                }
            }
        }
        .navigationTitle("Reserve Tickets")
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel") {
                    dismiss()
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        RaffleView()
    }
}
