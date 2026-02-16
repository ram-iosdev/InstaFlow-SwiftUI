//
//  ExploreGridCell.swift
//  InstaFlow
//
//  Created by LM10 on 12/02/26.
//

import SwiftUI

struct ExploreGridCell: View {

    let post: Post

    var body: some View {
        ZStack {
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
                        Color.gray.opacity(0.3)

                    @unknown default:
                        EmptyView()
                    }
                }
            }
        }
        .aspectRatio(1, contentMode: .fit) // ✅ Perfect square
        .clipped()
    }
}


#Preview {
    ExploreGridCell(post: MockPosts.posts.first!)
        .frame(width: 120)
}

