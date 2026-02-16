//
//  Post.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import Foundation

struct Post: Identifiable, Codable {
    let id: String
    let user: User

    let imageURLs: [String]      // supports carousel (1/3, 2/3)
    let caption: String?
    let location: String?

    let likesCount: Int
    let commentsCount: Int

    let isLiked: Bool
    let createdAt: Date
}
