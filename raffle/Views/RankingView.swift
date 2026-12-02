import SwiftUI

public struct RankingView: View {
    public init() {}

    public var body: some View {
        List {
            Section(header: Text("Maiores Compradores")) {
                HStack {
                    Text("1. João Silva").bold()
                    Spacer()
                    Text("15 bilhetes").foregroundStyle(.secondary)
                }
                HStack {
                    Text("2. Maria Santos").bold()
                    Spacer()
                    Text("10 bilhetes").foregroundStyle(.secondary)
                }
                HStack {
                    Text("3. Carlos Souza").bold()
                    Spacer()
                    Text("8 bilhetes").foregroundStyle(.secondary)
                }
            }
        }
        .navigationTitle("Ranking")
    }
}
