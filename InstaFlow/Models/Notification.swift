//
//  Notification.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import Foundation

enum NotificationType: String, Codable {
    case like
    case comment
    case follow
    case mention
}

struct AppNotification: Identifiable, Codable {
    let id: String
    let type: NotificationType

    let fromUser: User
    let post: Post?

    let message: String
    let createdAt: Date

    let isRead: Bool
}
