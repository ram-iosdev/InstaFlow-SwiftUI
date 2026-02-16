//
//  Message.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import Foundation

struct Message: Identifiable, Codable {
    let id: String
    let sender: User
    let receiver: User

    let text: String?
    let mediaURL: String?

    let isRead: Bool
    let createdAt: Date
}
