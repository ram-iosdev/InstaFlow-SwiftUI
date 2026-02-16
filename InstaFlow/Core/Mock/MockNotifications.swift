import Foundation

struct MockNotifications {

    static let notifications: [AppNotification] = [

        AppNotification(
            id: "n1",
            type: .like,
            fromUser: MockUsers.users[1],
            post: MockPosts.posts[0],
            message: "liked your photo",
            createdAt: Date().addingTimeInterval(-300),
            isRead: false
        ),

        AppNotification(
            id: "n2",
            type: .follow,
            fromUser: MockUsers.users[2],
            post: nil,
            message: "started following you",
            createdAt: Date().addingTimeInterval(-900),
            isRead: true
        ),

        AppNotification(
            id: "n3",
            type: .comment,
            fromUser: MockUsers.users[3],
            post: MockPosts.posts[1],
            message: "commented: Nice shot!",
            createdAt: Date().addingTimeInterval(-1800),
            isRead: false
        ),

        AppNotification(
            id: "n4",
            type: .like,
            fromUser: MockUsers.users[4],
            post: MockPosts.posts[2],
            message: "liked your post",
            createdAt: Date().addingTimeInterval(-2400),
            isRead: false
        ),

        AppNotification(
            id: "n5",
            type: .comment,
            fromUser: MockUsers.users[1],
            post: MockPosts.posts[3],
            message: "commented: 🔥🔥",
            createdAt: Date().addingTimeInterval(-3000),
            isRead: true
        ),

        AppNotification(
            id: "n6",
            type: .follow,
            fromUser: MockUsers.users[5],
            post: nil,
            message: "started following you",
            createdAt: Date().addingTimeInterval(-3600),
            isRead: false
        ),

        AppNotification(
            id: "n7",
            type: .like,
            fromUser: MockUsers.users[2],
            post: MockPosts.posts[4],
            message: "liked your photo",
            createdAt: Date().addingTimeInterval(-4200),
            isRead: true
        ),

        AppNotification(
            id: "n8",
            type: .comment,
            fromUser: MockUsers.users[3],
            post: MockPosts.posts[0],
            message: "commented: Amazing!",
            createdAt: Date().addingTimeInterval(-4800),
            isRead: false
        ),

        AppNotification(
            id: "n9",
            type: .like,
            fromUser: MockUsers.users[4],
            post: MockPosts.posts[1],
            message: "liked your post",
            createdAt: Date().addingTimeInterval(-5400),
            isRead: true
        ),

        AppNotification(
            id: "n10",
            type: .follow,
            fromUser: MockUsers.users[6],
            post: nil,
            message: "started following you",
            createdAt: Date().addingTimeInterval(-6000),
            isRead: false
        ),

        AppNotification(
            id: "n11",
            type: .comment,
            fromUser: MockUsers.users[2],
            post: MockPosts.posts[2],
            message: "commented: Love this!",
            createdAt: Date().addingTimeInterval(-6600),
            isRead: true
        ),

        AppNotification(
            id: "n12",
            type: .like,
            fromUser: MockUsers.users[5],
            post: MockPosts.posts[3],
            message: "liked your photo",
            createdAt: Date().addingTimeInterval(-7200),
            isRead: false
        ),

        AppNotification(
            id: "n13",
            type: .comment,
            fromUser: MockUsers.users[6],
            post: MockPosts.posts[4],
            message: "commented: Wow 😍",
            createdAt: Date().addingTimeInterval(-7800),
            isRead: true
        ),

        AppNotification(
            id: "n14",
            type: .follow,
            fromUser: MockUsers.users[7],
            post: nil,
            message: "started following you",
            createdAt: Date().addingTimeInterval(-8400),
            isRead: false
        ),

        AppNotification(
            id: "n15",
            type: .like,
            fromUser: MockUsers.users[3],
            post: MockPosts.posts[1],
            message: "liked your post",
            createdAt: Date().addingTimeInterval(-9000),
            isRead: true
        ),

        AppNotification(
            id: "n16",
            type: .comment,
            fromUser: MockUsers.users[4],
            post: MockPosts.posts[0],
            message: "commented: 🔥",
            createdAt: Date().addingTimeInterval(-9600),
            isRead: false
        ),

        AppNotification(
            id: "n17",
            type: .like,
            fromUser: MockUsers.users[1],
            post: MockPosts.posts[2],
            message: "liked your photo",
            createdAt: Date().addingTimeInterval(-10200),
            isRead: true
        ),

        AppNotification(
            id: "n18",
            type: .follow,
            fromUser: MockUsers.users[8],
            post: nil,
            message: "started following you",
            createdAt: Date().addingTimeInterval(-10800),
            isRead: false
        ),

        AppNotification(
            id: "n19",
            type: .comment,
            fromUser: MockUsers.users[5],
            post: MockPosts.posts[3],
            message: "commented: Perfect shot 👌",
            createdAt: Date().addingTimeInterval(-11400),
            isRead: true
        ),

        AppNotification(
            id: "n20",
            type: .like,
            fromUser: MockUsers.users[6],
            post: MockPosts.posts[4],
            message: "liked your post",
            createdAt: Date().addingTimeInterval(-12000),
            isRead: false
        )
    ]
}
