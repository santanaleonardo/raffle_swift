import SwiftUI

public struct QuestionsView: View {
    public init() {}

    public var body: some View {
        List {
            Section(header: Text("Dúvidas Frequentes")) {
                DisclosureGroup("Como faço para reservar um bilhete?") {
                    Text("Basta tocar em um bilhete disponível na grade e preencher seus dados de contato.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                DisclosureGroup("Como é feito o sorteio?") {
                    Text("O sorteio é realizado de forma 100% segura e aleatória pelo sistema.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .navigationTitle("Ajuda / Dúvidas")
    }
}
