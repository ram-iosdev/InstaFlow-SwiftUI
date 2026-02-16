//
//  LiveViewModel.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import Foundation
import Combine

final class LiveViewModel: ObservableObject {

    @Published var isLive: Bool = false
    @Published var viewersCount: Int = 1
    @Published var comments: [String] = [
        "👋 Hello",
        "🔥 Nice live!",
        "Where are you from?"
    ]

    func startLive() {
        isLive = true
        viewersCount = Int.random(in: 1...10)
    }

    func endLive() {
        isLive = false
        comments.removeAll()
    }

    func addComment(_ text: String) {
        guard !text.trimmed.isEmpty else { return }
        comments.append(text)
    }
}
