import SwiftUI

struct DoctorChatView: View {
    @StateObject private var viewModel = DoctorChatViewModel()

    var body: some View {
        VStack {
            ScrollView {
                VStack(spacing: 12) {
                    ForEach(viewModel.messages) { message in
                        DoctorChatBubbleView(message: message)
                    }
                }
                .padding(.horizontal)
            }

            Divider()

            HStack {
                TextField("Type a message...", text: $viewModel.userMessage)
                    .textFieldStyle(RoundedBorderTextFieldStyle())

                Button(action: {
                    viewModel.sendMessage()
                }) {
                    Image(systemName: "paperplane.fill")
                        .font(.title2)
                        .foregroundColor(.blue)
                }
            }
            .padding()
        }
        .navigationTitle("Doctor Chat")
    }
}
