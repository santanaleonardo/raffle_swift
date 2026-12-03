import SwiftUI

public struct TicketView: View {
    @State private var viewModel = TicketViewModel()
    @Environment(\.dismiss) private var dismiss

    public init() {}

    public var body: some View {
        NavigationStack {
            List {
                Section("Ticket Configuration") {
                    Toggle("Share Draw Date", isOn: $viewModel.shareDrawDate)
                    Toggle("Share Pix Key", isOn: $viewModel.sharePixKey)
                    Toggle("Share Paid Status", isOn: $viewModel.sharePaid)
                }

                Section("Tickets (\(viewModel.tickets.count))") {
                    ForEach(viewModel.tickets) { ticket in
                        HStack {
                            Text("Number #\(ticket.ticketNumber)")
                                .font(.headline)
                            Spacer()
                            Text(ticket.paid ? "Paid" : "Pending")
                                .font(.subheadline)
                                .foregroundColor(ticket.paid ? .green : .orange)
                        }
                    }
                }
            }
            .navigationTitle("Ticket Details & Share")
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
