import SwiftUI

struct InboxView: View {

    @StateObject private var viewModel = MessagesViewModel()
    @State private var searchText: String = ""

    var body: some View {
        List {
            ForEach(viewModel.conversations) { user in
                NavigationLink {
                    ChatView(user: user, viewModel: viewModel)
                } label: {
                    HStack(spacing: 12) {
                        ProfileImageView(
                            imageURL: user.profileImageURL,
                            size: 48
                        )

                        VStack(alignment: .leading, spacing: 4) {
                            Text(user.username)
                                .font(AppFonts.semibold(size: 14))

                            Text("Tap to chat")
                                .font(AppFonts.regular(size: 12))
                                .foregroundColor(.igSecondaryText)
                        }

                        Spacer()
                    }
                    .padding(.vertical, 6)
                }
            }
        }
        .listStyle(.plain)
        .navigationTitle("Messages")
        .navigationBarTitleDisplayMode(.inline)

        // 🔍 Instagram-style search
        .searchable(text: $searchText, prompt: "Search")
    }
}

#Preview {
    NavigationStack {
        InboxView()
            .environmentObject(AppTheme())
    }
}
