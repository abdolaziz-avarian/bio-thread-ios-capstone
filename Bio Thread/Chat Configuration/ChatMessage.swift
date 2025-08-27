import Foundation

enum MessageSender {
    case user
    case ai
    case doctor
}

struct ChatMessage: Identifiable {
    let id: UUID
    let sender: MessageSender
    let text: String
}
