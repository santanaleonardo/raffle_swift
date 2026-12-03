import SwiftUI

public struct RankingView: View {
    public init() {}

    public var body: some View {
        List {
            Section(header: Text("Top Buyers")) {
                HStack {
                    Text("1. John Smith").bold()
                    Spacer()
                    Text("15 tickets").foregroundStyle(.secondary)
                }
                HStack {
                    Text("2. Mary Jane").bold()
                    Spacer()
                    Text("10 tickets").foregroundStyle(.secondary)
                }
                HStack {
                    Text("3. Carlos Souza").bold()
                    Spacer()
                    Text("8 tickets").foregroundStyle(.secondary)
                }
            }
        }
        .navigationTitle("Ranking")
    }
}
