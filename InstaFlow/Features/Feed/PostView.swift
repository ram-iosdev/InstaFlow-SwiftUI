//
//  PostView.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import SwiftUI

struct PostView: View {

    let post: Post
    let likeAction: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {

            // MARK: - Header
            HStack {
                ProfileImageView(
                    imageURL: post.user.profileImageURL,
                    size: 36
                )

                VStack(alignment: .leading, spacing: 2) {
                    UserNameView(
                        username: post.user.username,
                        isVerified: post.user.isVerified
                    )

                    if let location = post.location {
                        Text(location)
                            .font(AppFonts.regular(size: 12))
                            .foregroundColor(.igSecondaryText)
                    }
                }

                Spacer()

                Image(systemName: "ellipsis")
            }
            .padding(.horizontal)

            // MARK: - Post Image
            TabView {
                ForEach(post.imageURLs, id: \.self) { url in
                    AsyncImage(url: URL(string: url)) { image in
                        image
                            .resizable()
                            .scaledToFill()
                    } placeholder: {
                        Color.gray.opacity(0.2)
                    }
                }
            }
            .frame(height: 400)
            .tabViewStyle(.page(indexDisplayMode: .automatic))
            .clipped()

            // MARK: - Actions
            PostActionView(
                isLiked: post.isLiked,
                likeAction: likeAction,
                commentAction: {},
                shareAction: {}
            )
            .padding(.horizontal)

            // MARK: - Likes
            Text("Liked by \(post.likesCount) people")
                .font(AppFonts.semibold(size: 14))
                .padding(.horizontal)

            // MARK: - Caption
            if let caption = post.caption {
                CaptionView(
                    username: post.user.username,
                    caption: caption
                )
                .padding(.horizontal)
            }

            // MARK: - Time
            Text(post.createdAt.timeAgo())
                .font(AppFonts.regular(size: 12))
                .foregroundColor(.igSecondaryText)
                .padding(.horizontal)
        }
    }
}


#Preview {
    PostView(
        post: MockPosts.posts.first!,
        likeAction: {}
    )
    .environmentObject(AppTheme())
}

