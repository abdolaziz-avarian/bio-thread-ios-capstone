import Foundation

struct DoctorMessageService {
    static let automatedResponses = [
        "I'm currently reviewing another patient's results. Please wait a moment.",
        "I'll get back to you shortly.",
        "Thank you for your patience.",
        "Please monitor your symptoms and rest for now.",
        "Make sure to drink plenty of fluids and avoid strenuous activities."
    ]
    
    static func generateResponse() -> String {
        return automatedResponses.randomElement() ?? "Please wait a moment."
    }
}
