import SwiftUI

struct ChatView: View {

    let user: User
    @ObservedObject var viewModel: MessagesViewModel

    @State private var messageText: String = ""

    var body: some View {
        VStack(spacing: 0) {

            // Messages
            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(viewModel.messages) { message in
                            MessageBubbleView(message: message)
                                .id(message.id)
                        }
                    }
                    .padding()
                }
                
                .onChange(of: viewModel.messages.map(\.id)) { _, _ in
                    if let last = viewModel.messages.last {
                        withAnimation(.easeOut(duration: 0.25)) {
                            proxy.scrollTo(last.id, anchor: .bottom)
                        }
                    }
                }
            }

            Divider()

            // Input bar
            HStack(spacing: 8) {
                TextField("Message...", text: $messageText)
                    .padding(10)
                    .background(Color.igSecondaryBackground)
                    .cornerRadius(20)

                Button {
                    sendMessage()
                } label: {
                    Text("Send")
                        .font(AppFonts.semibold(size: 14))
                        .foregroundColor(.igBlue)
                }
            }
            .padding()
            .background(Color.igBackground)
        }
        .navigationTitle(user.username)
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            viewModel.fetchMessages(with: user)
        }
    }

    private func sendMessage() {
        let trimmed = messageText.trimmed
        guard !trimmed.isEmpty else { return }
        viewModel.sendMessage(trimmed, to: user)
        messageText = ""
    }
}

#Preview {
    NavigationStack {
        ChatView(
            user: MockUsers.users.first { $0.id != MockUsers.currentUser.id }!,
            viewModel: MessagesViewModel()
        )
        .environmentObject(AppTheme())
    }
}
