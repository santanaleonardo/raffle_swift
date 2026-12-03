import SwiftUI

public struct QuestionsView: View {
    public init() {}

    public var body: some View {
        List {
            Section(header: Text("Frequently Asked Questions")) {
                DisclosureGroup("How do I reserve a ticket?") {
                    Text("Simply tap an available ticket on the grid and fill in your contact details.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                DisclosureGroup("How is the draw conducted?") {
                    Text("The draw is conducted securely and randomly by the system.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .navigationTitle("Help / FAQ")
    }
}
