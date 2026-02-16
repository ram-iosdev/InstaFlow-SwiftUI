//
//  User.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import Foundation

struct User: Identifiable, Codable {
    let id: String
    let username: String
    let fullName: String
    let profileImageURL: String
    let bio: String?
    let website: String?

    let postsCount: Int
    let followersCount: Int
    let followingCount: Int

    let isVerified: Bool
    let isPrivate: Bool
}
