import SwiftUI

struct MessageBubbleView: View {

    let message: Message

    var isCurrentUser: Bool {
        message.sender.id == MockUsers.currentUser.id
    }

    var body: some View {
        HStack {
            if isCurrentUser { Spacer() }

            Text(message.text ?? "")
                .font(AppFonts.regular(size: 14))
                .padding(10)
                .background(
                    isCurrentUser
                    ? Color.igBlue
                    : Color.igSecondaryBackground
                )
                .foregroundColor(
                    isCurrentUser
                    ? .white
                    : .igPrimaryText
                )
                .cornerRadius(16)
                .frame(maxWidth: 250, alignment: isCurrentUser ? .trailing : .leading)

            if !isCurrentUser { Spacer() }
        }
    }
}

#Preview {
    MessageBubbleView(
        message: Message(
            id: "m1",
            sender: MockUsers.currentUser,
            receiver: MockUsers.users[1],
            text: "Hello 👋",
            mediaURL: nil,
            isRead: true,
            createdAt: Date()
        )
    )
}
