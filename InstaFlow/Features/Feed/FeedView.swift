import SwiftUI

struct FeedView: View {

    @StateObject private var viewModel = FeedViewModel()

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading {
                    LoaderView()
                } else if viewModel.posts.isEmpty {
                    EmptyStateView(
                        title: "No Posts",
                        message: "Follow people to see their posts here.",
                        systemImage: "photo.on.rectangle"
                    )
                } else {
                    ScrollView {
                        LazyVStack(spacing: 24) {
                            ForEach(viewModel.posts) { post in
                                PostView(
                                    post: post,
                                    likeAction: {
                                        viewModel.toggleLike(for: post)
                                    }
                                )
                            }
                        }
                        .padding(.top, 12)
                    }
                }
            }
            .navigationTitle("InstaFlow")
            .navigationBarTitleDisplayMode(.inline)
            .background(Color.igBackground)

            
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    NavigationLink {
                        InboxView()
                    } label: {
                        Image(systemName: "paperplane")
                            .font(.system(size: 18))
                            .foregroundColor(.igPrimaryText)
                    }
                }
            }
        }
    }
}

#Preview {
    FeedView()
        .environmentObject(AppTheme())
}
