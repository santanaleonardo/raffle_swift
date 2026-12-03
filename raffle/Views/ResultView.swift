import SwiftUI

public struct ResultView: View {
    public init() {}

    public var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "trophy.fill")
                .font(.system(size: 80))
                .foregroundStyle(.yellow)
                .padding()

            Text("Draw Completed!")
                .font(.title)
                .bold()

            List {
                Section(header: Text("Official Winners")) {
                    HStack {
                        Text("1st Prize").bold()
                        Spacer()
                        Text("Ticket #45 - John Smith")
                    }
                    HStack {
                        Text("2nd Prize").bold()
                        Spacer()
                        Text("Ticket #12 - Mary Jane")
                    }
                }
            }
        }
        .navigationTitle("Draw Result")
    }
}
