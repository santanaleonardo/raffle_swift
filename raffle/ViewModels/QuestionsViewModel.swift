import Foundation
import Observation

@Observable
public class QuestionsViewModel {
    public var questions: [Question] = [
        Question(question: 1, response: 1, selected: false),
        Question(question: 2, response: 2, selected: false),
        Question(question: 3, response: 3, selected: false),
        Question(question: 4, response: 4, selected: false),
        Question(question: 5, response: 5, selected: false),
        Question(question: 6, response: 6, selected: false),
        Question(question: 7, response: 7, selected: false),
        Question(question: 8, response: 8, selected: false)
    ]

    public init() {}

    public func changeSelected(index: Int) {
        guard index >= 0 && index < questions.count else { return }
        questions[index].selected.toggle()
    }

    public func questionTitle(for index: Int) -> String {
        switch index {
        case 0: return "How to manage visible numbers in raffle?"
        case 1: return "How does premium subscription work?"
        case 2: return "How to change currency and language?"
        case 3: return "How to recover account password?"
        case 4: return "Can I access my raffles from multiple devices?"
        case 5: return "How do automatic payments work?"
        case 6: return "How to control payment status?"
        case 7: return "Why are ticket numbers not appearing?"
        default: return "Question \(index + 1)"
        }
    }

    public func questionAnswer(for index: Int) -> String {
        switch index {
        case 0: return "You can configure the number of visible digits in the raffle settings or share menu."
        case 1: return "Premium subscription removes all ads and unlocks advanced features like online publishing and backup."
        case 2: return "Currency and language can be adjusted in your account settings or device preferences."
        case 3: return "Use the 'Forgot Password' option on the login screen to receive recovery instructions via e-mail."
        case 4: return "Yes, log in with your account credentials on any supported device to sync your raffles."
        case 5: return "Automatic payments integrate with secure gateways to verify ticket purchases instantly."
        case 6: return "You can filter tickets by paid, pending, or reserved status in the raffle details screen."
        case 7: return "Ensure your ticket range is correctly generated and that no filter is hiding your tickets."
        default: return "Detailed answer for question \(index + 1)."
        }
    }
}
