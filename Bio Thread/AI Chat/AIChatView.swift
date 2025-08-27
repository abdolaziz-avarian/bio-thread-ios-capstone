import SwiftUI

struct AIChatView: View {
    @StateObject private var viewModel = AIChatViewModel()
    
    var body: some View {
        VStack {
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 12) {
                    ForEach(viewModel.messages) { msg in
                        ChatBubbleView(message: msg)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.top, 8)
            }

            if viewModel.isLoading {
                ProgressView()
                    .padding(.bottom, 4)
            }

            Divider()

            HStack {
                TextField("Ask something...", text: $viewModel.userInput)
                    .padding(10)
                    .background(Color(.tertiarySystemBackground))
                    .foregroundColor(Color(.label))
                    .cornerRadius(10)

                Button("Send") {
                    viewModel.sendMessage()
                }
                .disabled(viewModel.userInput.isEmpty)
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 8)
        }
        .background(Color(.systemBackground))
        .navigationTitle("AI Chat")
    }
}
