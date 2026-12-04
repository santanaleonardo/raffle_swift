import SwiftUI
import UIKit

public struct PreloadView: View {
    @State private var viewModel = PreloadViewModel()
    var onFinishedLoading: (() -> Void)?

    public init(onFinishedLoading: (() -> Void)? = nil) {
        self.onFinishedLoading = onFinishedLoading
    }

    public var body: some View {
        ZStack {
            Color(.systemBackground)
                .ignoresSafeArea()

            VStack(spacing: 24) {
                Image(systemName: "ticket.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.accentColor)

                Text("Raffle")
                    .font(.largeTitle)
                    .bold()

                ProgressView()
                    .scaleEffect(1.2)
                    .padding(.top, 20)

                Text("Loading your raffles...")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
        .onAppear {
            viewModel.initializeApp {
                onFinishedLoading?()
            }
        }
    }
}
