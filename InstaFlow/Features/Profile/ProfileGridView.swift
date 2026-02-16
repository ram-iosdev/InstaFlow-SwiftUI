import SwiftUI

struct ProfileGridView: View {

    let posts: [Post]

    private let columns = [
        GridItem(.flexible(), spacing: 1),
        GridItem(.flexible(), spacing: 1),
        GridItem(.flexible(), spacing: 1)
    ]

    var body: some View {
        LazyVGrid(columns: columns, spacing: 1) {
            ForEach(posts) { post in
                if let urlString = post.imageURLs.first,
                   let url = URL(string: urlString) {

                    AsyncImage(url: url) { phase in
                        switch phase {
                        case .empty:
                            Color.gray.opacity(0.2)

                        case .success(let image):
                            image
                                .resizable()
                                .scaledToFill()

                        case .failure:
                            Color.red.opacity(0.2)

                        @unknown default:
                            EmptyView()
                        }
                    }
                    .frame(height: 120)
                    .clipped()
                }
            }
        }
        .padding(.horizontal, 1)
    }
}

#Preview {
    ProfileGridView(posts: MockPosts.posts)
}
