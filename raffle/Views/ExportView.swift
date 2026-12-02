import SwiftUI

public struct ExportView: View {
    public init() {}

    public var body: some View {
        VStack(spacing: 25) {
            Image(systemName: "doc.text.fill")
                .font(.system(size: 70))
                .foregroundStyle(.blue)

            Text("Exportar Relatórios")
                .font(.title2)
                .bold()

            Text("Baixe a lista completa de bilhetes vendidos e compradores em formato compatível com Excel ou PDF.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            Button(action: { print("Exportando Excel...") }) {
                Label("Exportar para Excel (.csv)", systemImage: "tablecells")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }
            .padding(.horizontal)

            Button(action: { print("Exportando PDF...") }) {
                Label("Exportar Relatório PDF", systemImage: "doc.pdf")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.red)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }
            .padding(.horizontal)

            Spacer()
        }
        .padding(.top, 40)
        .navigationTitle("Exportar")
    }
}
