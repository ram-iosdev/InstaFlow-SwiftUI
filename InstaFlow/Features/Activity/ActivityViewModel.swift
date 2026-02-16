//
//  ActivityViewModel.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import Foundation
import Combine

final class ActivityViewModel: ObservableObject {
    
    @Published var notifications: [AppNotification] = []
    
    init() {
        fetchNotifications()
    }
    
    func fetchNotifications() {
        notifications = MockNotifications.notifications
    }
    
    func markAsRead(_ notification: AppNotification) {
        guard let index = notifications.firstIndex(where: {$0.id == notification.id}) else {
            return
        }
        
        notifications[index] = AppNotification(
            id: notification.id,
            type: notification.type,
            fromUser: notification.fromUser,
            post: notification.post,
            message: notification.message,
            createdAt: notification.createdAt,
            isRead: true
        )
    }
}

