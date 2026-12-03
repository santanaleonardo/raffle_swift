import SwiftUI

public struct ExportView: View {
    public init() {}

    public var body: some View {
        VStack(spacing: 25) {
            Image(systemName: "doc.text.fill")
                .font(.system(size: 70))
                .foregroundStyle(.blue)

            Text("Export Reports")
                .font(.title2)
                .bold()

            Text("Download the complete list of sold tickets and buyers in Excel or PDF compatible format.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            Button(action: { print("Exporting Excel...") }) {
                Label("Export to Excel (.csv)", systemImage: "tablecells")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }
            .padding(.horizontal)

            Button(action: { print("Exporting PDF...") }) {
                Label("Export PDF Report", systemImage: "doc.pdf")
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
        .navigationTitle("Export")
    }
}
