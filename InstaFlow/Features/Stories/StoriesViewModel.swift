//
//  StoriesViewModel.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import Foundation
import Combine

final class StoriesViewModel: ObservableObject {
    
    @Published var stories: [Story] = []
    @Published var selectedStory: Story?
    
    init() {
        fetchStories()
    }
    
    func fetchStories() {
        // Mock data
        stories = MockStories.stories
    }
    
    func openStory(_ story: Story) {
        selectedStory = story
    }
    
    func closeStory() {
        selectedStory = nil
    }
}
