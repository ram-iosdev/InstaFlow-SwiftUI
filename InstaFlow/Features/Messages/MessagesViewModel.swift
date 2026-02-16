//
//  MessagesViewModel.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import Foundation
import Combine

final class MessagesViewModel: ObservableObject {

    @Published var conversations: [User] = []
    @Published var messages: [Message] = []

    init() {
        fetchConversations()
    }

    func fetchConversations() {
        // Mock conversations (excluding current user)
        conversations = MockUsers.users.filter {
            $0.id != MockUsers.currentUser.id
        }
    }

    func fetchMessages(with user: User) {
        messages = [
            Message(
                id: "m1",
                sender: user,
                receiver: MockUsers.currentUser,
                text: "Hey! How are you?",
                mediaURL: nil,
                isRead: true,
                createdAt: Date().addingTimeInterval(-300)
            ),
            Message(
                id: "m2",
                sender: MockUsers.currentUser,
                receiver: user,
                text: "All good! Building InstaFlow 😄",
                mediaURL: nil,
                isRead: true,
                createdAt: Date().addingTimeInterval(-200)
            )
        ]
    }

    func sendMessage(_ text: String, to user: User) {
        let newMessage = Message(
            id: UUID().uuidString,
            sender: MockUsers.currentUser,
            receiver: user,
            text: text,
            mediaURL: nil,
            isRead: false,
            createdAt: Date()
        )

        messages.append(newMessage)
    }
}
