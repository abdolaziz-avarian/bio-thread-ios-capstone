import Foundation

class AIChatViewModel: ObservableObject {
    @Published var messages: [ChatMessage] = []
    @Published var userInput: String = ""
    @Published var isLoading: Bool = false

    func sendMessage() {
        let userMsg = ChatMessage(id: UUID(), sender: .user, text: userInput)
        messages.append(userMsg)
        isLoading = true

        AIChatService.sendMessage(userInput) { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                self?.userInput = ""
                switch result {
                case .success(let reply):
                    let aiMsg = ChatMessage(id: UUID(), sender: .ai, text: reply)
                    self?.messages.append(aiMsg)
                case .failure(let error):
                    let errorMsg = ChatMessage(id: UUID(), sender: .ai, text: "Error: \(error.localizedDescription)")
                    self?.messages.append(errorMsg)
                }
            }
        }
    }
}
