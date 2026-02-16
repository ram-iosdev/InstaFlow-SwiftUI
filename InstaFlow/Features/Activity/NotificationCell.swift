import SwiftUI

struct NotificationCell: View {

    let notification: AppNotification
    let onTap: () -> Void

    var body: some View {
        HStack(spacing: 12) {

            // Profile image
            ProfileImageView(
                imageURL: notification.fromUser.profileImageURL,
                size: 44
            )

            // Message
            VStack(alignment: .leading, spacing: 4) {

                Text(attributedMessage)
                    .lineLimit(2)

                Text(notification.createdAt.timeAgo())
                    .font(AppFonts.regular(size: 12))
                    .foregroundColor(.igSecondaryText)
            }

            Spacer()

            // Post thumbnail (if available)
            if let post = notification.post,
               let imageURL = post.imageURLs.first {

                AsyncImage(url: URL(string: imageURL)) { image in
                    image
                        .resizable()
                        .scaledToFill()
                } placeholder: {
                    Color.gray.opacity(0.2)
                }
                .frame(width: 44, height: 44)
                .clipped()
                .cornerRadius(6)
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 8)
        .background(notification.isRead ? Color.clear : Color.igSecondaryBackground)
        .onTapGesture {
            onTap()
        }
    }

    // MARK: - Attributed Message
    private var attributedMessage: AttributedString {
        var text = AttributedString("\(notification.fromUser.username) \(notification.message)")

        if let range = text.range(of: notification.fromUser.username) {
            text[range].font = .system(size: 14, weight: .semibold)
        }

        text.foregroundColor = .igPrimaryText
        return text
    }
}


#Preview {
    NotificationCell(
        notification: MockNotifications.notifications.first!,
        onTap: {}
    )
    .environmentObject(AppTheme())
}
