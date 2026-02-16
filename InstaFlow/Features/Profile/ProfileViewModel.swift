//
//  ProfileViewModel.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import Foundation
import Combine

final class ProfileViewModel: ObservableObject {

    @Published var user: User
    @Published var posts: [Post] = []

    init(user: User) {
        self.user = user
        fetchUserPosts()
    }

    private func fetchUserPosts() {
        // Mock: filter posts by user
        posts = MockPosts.posts.filter { $0.user.id == user.id }
    }
}
