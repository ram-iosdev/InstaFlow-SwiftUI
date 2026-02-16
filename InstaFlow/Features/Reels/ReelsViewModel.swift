//
//  ReelsViewModel.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import Foundation
import Combine

final class ReelsViewModel: ObservableObject {
    @Published var reels: [Reel] = []
    
    init() {
        fetchReels()
    }
    
    func fetchReels() {
        reels = MockReels.reels
    }
}
