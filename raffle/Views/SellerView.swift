import SwiftUI

public struct SellerView: View {
    @State private var viewModel = SellerViewModel()
    @Environment(\.dismiss) private var dismiss

    public init() {}

    public var body: some View {
        NavigationStack {
            ZStack {
                List {
                    Section("Authorized Sellers") {
                        if viewModel.ranking.isEmpty {
                            Text("No sellers added yet.")
                                .foregroundColor(.secondary)
                        } else {
                            ForEach(viewModel.ranking) { seller in
                                HStack {
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(seller.name)
                                            .font(.headline)
                                        if let email = seller.email, !email.isEmpty {
                                            Text(email)
                                                .font(.subheadline)
                                                .foregroundColor(.secondary)
                                        }
                                    }
                                    Spacer()
                                    Button(role: .destructive) {
                                        viewModel.deleteRanking = seller
                                    } label: {
                                        Image(systemName: "trash")
                                            .foregroundColor(.red)
                                    }
                                }
                            }
                        }
                    }
                }

                if viewModel.isLoading {
                    ProgressView()
                }
            }
            .navigationTitle("Manage Sellers")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Close") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        viewModel.createDialog = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .onAppear {
                viewModel.loadData()
            }
            .sheet(isPresented: $viewModel.createDialog) {
                NavigationStack {
                    Form {
                        Section("Seller Information") {
                            TextField("Seller E-mail", text: $viewModel.email)
                                .textInputAutocapitalization(.never)
                                .keyboardType(.emailAddress)
                            if let error = viewModel.errorEmail {
                                Text(error)
                                    .foregroundColor(.red)
                                    .font(.caption)
                            }
                        }
                    }
                    .navigationTitle("Add Seller")
                    .navigationBarTitleDisplayMode(.inline)
                    .toolbar {
                        ToolbarItem(placement: .cancellationAction) {
                            Button("Cancel") {
                                viewModel.createDialog = false
                            }
                        }
                        ToolbarItem(placement: .confirmationAction) {
                            Button("Add") {
                                Task {
                                    await viewModel.createSeller()
                                }
                            }
                        }
                    }
                }
                .presentationDetents([.medium])
            }
        }
    }
}
