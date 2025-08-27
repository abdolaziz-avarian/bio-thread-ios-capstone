import SwiftUI

struct DoctorChatBubbleView: View {
    var message: ChatMessage

    var body: some View {
        HStack {
            if message.sender == .doctor {
                Text(message.text)
                    .padding(12)
                    .foregroundColor(Color(.label))
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(12)
                    .frame(maxWidth: UIScreen.main.bounds.width * 0.75, alignment: .leading)
                Spacer()
            } else {
                Spacer()
                Text(message.text)
                    .padding(12)
                    .foregroundColor(.white)
                    .background(Color.accentColor)
                    .cornerRadius(12)
                    .frame(maxWidth: UIScreen.main.bounds.width * 0.75, alignment: .trailing)
            }
        }
    }
}
