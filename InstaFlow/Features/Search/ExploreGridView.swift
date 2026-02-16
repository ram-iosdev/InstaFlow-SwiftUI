//
//  ExploreGridView.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import SwiftUI

struct ExploreGridView: View {

    let posts: [Post]

    private let spacing: CGFloat = 1

    private var columns: [GridItem] {
        Array(
            repeating: GridItem(.flexible(), spacing: spacing),
            count: 3
        )
    }

    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: spacing) {
                ForEach(posts) { post in
                    ExploreGridCell(post: post)
                }
            }
        }
        .background(Color.igBackground)
    }
}


#Preview {
    ExploreGridView(posts: MockPosts.posts)
        .environmentObject(AppTheme())
}
