import SwiftUI

public struct ResultView: View {
    public init() {}

    public var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "trophy.fill")
                .font(.system(size: 80))
                .foregroundStyle(.yellow)
                .padding()

            Text("Sorteio Realizado!")
                .font(.title)
                .bold()

            List {
                Section(header: Text("Ganhadores Oficiais")) {
                    HStack {
                        Text("1º Prêmio").bold()
                        Spacer()
                        Text("Bilhete #45 - João Silva")
                    }
                    HStack {
                        Text("2º Prêmio").bold()
                        Spacer()
                        Text("Bilhete #12 - Maria Santos")
                    }
                }
            }
        }
        .navigationTitle("Resultado do Sorteio")
    }
}
