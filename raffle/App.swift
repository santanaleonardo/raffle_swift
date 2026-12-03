import SwiftUI

@main
struct RaffleApp: App {
    @State private var isPreloaded = false

    var body: some Scene {
        WindowGroup {
            if isPreloaded {
                MainContainerView()
            } else {
                PreloadView(onFinishedLoading: {
                    withAnimation {
                        isPreloaded = true
                    }
                })
            }
        }
    }
}
