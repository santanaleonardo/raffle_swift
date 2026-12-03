import SwiftUI

public struct QuestionsView: View {
    @State private var viewModel = QuestionsViewModel()
    @Environment(\.dismiss) private var dismiss

    public init() {}

    public var body: some View {
        NavigationStack {
            List {
                ForEach(Array(viewModel.questions.enumerated()), id: \.offset) { index, question in
                    DisclosureGroup(
                        isExpanded: Binding(
                            get: { question.selected },
                            set: { _ in viewModel.changeSelected(index: index) }
                        )
                    ) {
                        Text(viewModel.questionAnswer(for: index))
                            .font(.body)
                            .foregroundColor(.secondary)
                            .padding(.top, 4)
                    } label: {
                        Text(viewModel.questionTitle(for: index))
                            .font(.headline)
                            .foregroundColor(.primary)
                    }
                    .padding(.vertical, 4)
                }
            }
            .navigationTitle("Frequently Asked Questions")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Close") {
                        dismiss()
                    }
                }
            }
        }
    }
}
