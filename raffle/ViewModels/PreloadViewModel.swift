import Foundation
import Observation

@Observable
public class PreloadViewModel {
    public var isLoading: Bool = true
    public var isReady: Bool = false

    public init() {}

    public func checkAuth() async {
        try? await Task.sleep(nanoseconds: 1_000_000_000)
        isLoading = false
        isReady = true
    }
}
