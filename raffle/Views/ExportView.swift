import SwiftUI

public struct ExportView: View {
    @State private var viewModel = ExportViewModel()
    @Environment(\.dismiss) private var dismiss
    @State private var exportedFileURL: URL? = nil
    @State private var showShareSheet: Bool = false

    public init() {}

    public var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Image(systemName: "doc.text.fill")
                    .font(.system(size: 64))
                    .foregroundColor(.accentColor)
                    .padding(.top, 40)

                Text("Export Raffle Data")
                    .font(.title2)
                    .bold()

                Text("Generate and export a spreadsheet containing all tickets, buyers, and payment statuses for '\(viewModel.raffle.name)'.")
                    .font(.body)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.secondary)
                    .padding(.horizontal, 24)

                if viewModel.isGeneratingExcel {
                    ProgressView("Generating spreadsheet...")
                        .padding()
                }

                if let success = viewModel.successMessage {
                    Text(success)
                        .foregroundColor(.green)
                        .font(.subheadline)
                }

                if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                        .font(.subheadline)
                }

                Spacer()

                Button {
                    viewModel.generateExcel { url in
                        if let url = url {
                            exportedFileURL = url
                            showShareSheet = true
                        }
                    }
                } label: {
                    HStack {
                        Image(systemName: "square.and.arrow.up")
                        Text("Export to CSV / Excel")
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.accentColor)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 30)
                .disabled(viewModel.isGeneratingExcel)
            }
            .navigationTitle("Export Report")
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
            .sheet(isPresented: $showShareSheet) {
                if let url = exportedFileURL {
                    ShareSheet(activityItems: [url])
                }
            }
        }
    }
}

struct ShareSheet: UIViewControllerRepresentable {
    var activityItems: [Any]
    var applicationActivities: [UIActivity]? = nil

    func makeUIViewController(context: Context) -> UIActivityViewController {
        let controller = UIActivityViewController(activityItems: activityItems, applicationActivities: applicationActivities)
        return controller
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}
