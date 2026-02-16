//
//  Story.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import Foundation

struct Story: Identifiable, Codable {
    let id: String
    let user: User

    let mediaURL: String
    let isVideo: Bool

    let isViewed: Bool
    let createdAt: Date
}
