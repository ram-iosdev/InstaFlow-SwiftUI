//
//  SearchView.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import SwiftUI

struct SearchView: View {
    
    @StateObject private var viewModel = SearchViewModel()
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                // Search Bar
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.igSecondaryText)
                    
                    TextField("Search", text: $viewModel.searchText)
                        .onChange(of: viewModel.searchText, initial: false) { _, _ in
                            viewModel.filterPosts()
                        }
                }
                .padding(10)
                .background(Color.igSecondaryBackground)
                .cornerRadius(10)
                .padding(.horizontal)
                
                // Explore Grid
                ExploreGridView(posts: viewModel.filteredPosts)
            }
            .navigationTitle("Search")
            .navigationBarTitleDisplayMode(.inline)
            .background(Color.igBackground)
        }
    }
}

#Preview {
    SearchView()
        .environmentObject(AppTheme())
}

