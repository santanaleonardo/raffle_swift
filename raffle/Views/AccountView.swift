import SwiftUI

public struct AccountView: View {
    @State private var viewModel = AccountViewModel()
    var openDrawer: (() -> Void)? = nil

    public init(openDrawer: (() -> Void)? = nil) {
        self.openDrawer = openDrawer
    }

    public var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                if viewModel.isLoading {
                    ProgressView("Carregando...")
                } else {
                    Text("Tela de Account")
                        .font(.title2)
                        .bold()

                    if let error = viewModel.errorMessage {
                        Text(error)
                            .foregroundStyle(.red)
                            .font(.caption)
                    }
                }
            }
            .padding()
            .navigationTitle("Account")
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
            .task {
                await viewModel.loadData()
            }
        }
    }
}

#Preview {
    NavigationStack {
        AccountView()
    }
}
