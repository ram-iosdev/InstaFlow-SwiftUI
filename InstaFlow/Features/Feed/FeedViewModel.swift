//
//  FeedViewModel.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import Foundation
import Combine

final class FeedViewModel: ObservableObject {
    
    @Published var posts: [Post] = []
    @Published var isLoading: Bool = false
    
    init() {
        fetchFeed()
    }
    
    func fetchFeed() {
        isLoading = true
        
        // Mock API delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
            self.posts = MockPosts.posts
            self.isLoading = false
        }
    }
    
    func toggleLike(for post: Post) {
        guard let index = posts.firstIndex(where: {$0.id == post.id}) else {return}
        
        let updatedPost = Post(
            id: post.id,
            user: post.user,
            imageURLs: post.imageURLs,
            caption: post.caption,
            location: post.location,
            likesCount: post.isLiked ? post.likesCount - 1 : post.likesCount + 1,
            commentsCount: post.commentsCount,
            isLiked: !post.isLiked,
            createdAt: post.createdAt
        )
        
        posts[index] = updatedPost
    }
}
