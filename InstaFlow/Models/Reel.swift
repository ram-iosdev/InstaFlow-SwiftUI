//
//  Reel.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import Foundation

struct Reel: Identifiable, Codable {
    let id: String
    let user: User

    let videoURL: String
    let caption: String?

    let likesCount: Int
    let commentsCount: Int
    let sharesCount: Int

    let isLiked: Bool
    let createdAt: Date
}
