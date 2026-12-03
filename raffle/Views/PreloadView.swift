import SwiftUI

public struct PreloadView: View {
    @State private var viewModel = PreloadViewModel()

    public init() {}

    public var body: some View {
        Group {
            if viewModel.isReady {
                MainContainerView()
            } else {
                VStack(spacing: 20) {
                    Image(systemName: "ticket.fill")
                        .font(.system(size: 80))
                        .foregroundStyle(.blue)
                    Text("Raffle")
                        .font(.largeTitle)
                        .bold()
                    ProgressView()
                        .padding()
                }
                .task {
                    await viewModel.checkAuth()
                }
            }
        }
    }
}
