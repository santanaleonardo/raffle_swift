import SwiftUI

public struct CreateRaffleView: View {
    @State private var viewModel = CreateRaffleViewModel()
    @Environment(\.dismiss) private var dismiss

    public init() {}

    public var body: some View {
        NavigationStack {
            Form {
                Section("Raffle Information") {
                    TextField("Raffle Name", text: $viewModel.name)
                    TextField("Description", text: $viewModel.description, axis: .vertical)
                        .lineLimit(3...6)
                }

                Section("Configuration") {
                    Stepper("Total Numbers: \(viewModel.amountNumbers)", value: $viewModel.amountNumbers, in: 10...10000, step: 10)
                    HStack {
                        Text("Ticket Price ($)")
                        Spacer()
                        TextField("Price", value: $viewModel.ticketPrice, format: .number)
                            .keyboardType(.decimalPad)
                            .multilineTextAlignment(.trailing)
                    }
                    TextField("Draw Date (e.g. 2026-12-31)", text: $viewModel.drawDate)
                    TextField("Pix Key / Payment Info", text: $viewModel.pixKey)
                }

                if let error = viewModel.errorMessage {
                    Section {
                        Text(error)
                            .foregroundColor(.red)
                    }
                }
            }
            .navigationTitle("Create New Raffle")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        viewModel.saveRaffle { success in
                            if success {
                                dismiss()
                            }
                        }
                    }
                }
            }
        }
    }
}
