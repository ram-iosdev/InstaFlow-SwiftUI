//
//  SearchViewModel.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import Foundation
import Combine

final class SearchViewModel: ObservableObject {
    
    @Published var searchText: String = ""
    @Published var posts: [Post] = []
    @Published var filteredPosts: [Post] = []
    
    init() {
        fetchExplorePosts()
    }
    
    func fetchExplorePosts() {
        posts = MockPosts.posts
        filteredPosts = posts
    }
    
    func filterPosts() {
        guard !searchText.trimmed.isEmpty else {
            filteredPosts = posts
            return
        }
        
        filteredPosts = posts.filter {
            $0.user.username
                .lowercased()
                .contains(searchText.lowercased())
        }
    }
}
