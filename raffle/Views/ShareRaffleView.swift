import SwiftUI

public struct ShareRaffleView: View {
    @State private var viewModel = ShareRaffleViewModel()
    @Environment(\.dismiss) private var dismiss
    @State private var showShareSheet: Bool = false

    public init() {}

    public var body: some View {
        NavigationStack {
            Form {
                Section("Share Message") {
                    TextEditor(text: $viewModel.message)
                        .frame(height: 120)
                }

                Section("Sharing Options") {
                    Toggle("Include Draw Date", isOn: $viewModel.shareDrawDate)
                    Toggle("Only Available Tickets", isOn: Binding(
                        get: { viewModel.shareOnlAvailable },
                        set: { viewModel.setShareOnlAvailable($0) }
                    ))
                }

                Section("Preview Summary") {
                    LabeledContent("Raffle Name", value: viewModel.raffle.name)
                    LabeledContent("Ticket Price", value: "$\(viewModel.raffle.ticketPrice)")
                    LabeledContent("Total Tickets", value: "\(viewModel.tickets.count)")
                }
            }
            .navigationTitle("Share Raffle")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Share") {
                        showShareSheet = true
                    }
                }
            }
            .onAppear {
                viewModel.loadData()
            }
            .sheet(isPresented: $showShareSheet) {
                ShareSheet(activityItems: [viewModel.message])
            }
        }
    }
}
