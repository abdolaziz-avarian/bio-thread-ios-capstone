import Foundation
import SwiftUI

class DoctorChatViewModel: ObservableObject {
    @Published var messages: [ChatMessage] = []
    @Published var userMessage: String = ""

    func sendMessage() {
        // Skip empty messages
        guard !userMessage.trimmingCharacters(in: .whitespaces).isEmpty else { return }

        // Add user message
        let userMsg = ChatMessage(id: UUID(), sender: .user, text: userMessage)
        messages.append(userMsg)
        userMessage = ""

        // Simulate delay and append automated doctor response
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            let responseText = DoctorMessageService.generateResponse()
            let doctorMsg = ChatMessage(id: UUID(), sender: .doctor, text: responseText)
            self.messages.append(doctorMsg)
        }
    }
}
