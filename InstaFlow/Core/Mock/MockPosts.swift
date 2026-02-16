import Foundation

struct MockPosts {

    static let posts: [Post] = [

        // =====================================================
        // ✅ CURRENT USER POSTS (5)
        // =====================================================

        Post(
            id: "p1",
            user: MockUsers.currentUser,
            imageURLs: ["https://picsum.photos/id/10/500/500"],
            caption: "Building InstaFlow with SwiftUI 🚀",
            location: nil,
            likesCount: 120,
            commentsCount: 14,
            isLiked: true,
            createdAt: Date().addingTimeInterval(-300)
        ),

        Post(
            id: "p2",
            user: MockUsers.currentUser,
            imageURLs: ["https://picsum.photos/id/11/500/500"],
            caption: "Consistency over motivation 🔁",
            location: nil,
            likesCount: 98,
            commentsCount: 9,
            isLiked: false,
            createdAt: Date().addingTimeInterval(-600)
        ),

        Post(
            id: "p3",
            user: MockUsers.currentUser,
            imageURLs: ["https://picsum.photos/id/12/500/500"],
            caption: "One step at a time 👣",
            location: nil,
            likesCount: 210,
            commentsCount: 18,
            isLiked: true,
            createdAt: Date().addingTimeInterval(-900)
        ),

        Post(
            id: "p4",
            user: MockUsers.currentUser,
            imageURLs: ["https://picsum.photos/id/24/500/500"],
            caption: "Late nights, clean code 🌙",
            location: nil,
            likesCount: 156,
            commentsCount: 12,
            isLiked: false,
            createdAt: Date().addingTimeInterval(-1200)
        ),

        Post(
            id: "p5",
            user: MockUsers.currentUser,
            imageURLs: ["https://picsum.photos/id/25/500/500"],
            caption: "Learning never stops 📚",
            location: nil,
            likesCount: 189,
            commentsCount: 21,
            isLiked: true,
            createdAt: Date().addingTimeInterval(-1500)
        ),

        // =====================================================
        // OTHER USERS POSTS (15)
        // =====================================================

        Post(
            id: "p6",
            user: MockUsers.users[1],
            imageURLs: [
                "https://picsum.photos/id/13/500/500",
                "https://picsum.photos/id/14/500/500"
            ],
            caption: "The game in Japan was amazing 🇯🇵",
            location: "Tokyo, Japan",
            likesCount: 44686,
            commentsCount: 372,
            isLiked: true,
            createdAt: Date().addingTimeInterval(-1800)
        ),

        Post(
            id: "p7",
            user: MockUsers.users[2],
            imageURLs: ["https://picsum.photos/id/15/500/500"],
            caption: "Quiet moments under loud dreams ✨",
            location: nil,
            likesCount: 12840,
            commentsCount: 98,
            isLiked: false,
            createdAt: Date().addingTimeInterval(-2100)
        ),

        Post(
            id: "p8",
            user: MockUsers.users[3],
            imageURLs: ["https://picsum.photos/id/16/500/500"],
            caption: "Chasing light, not people 🌅",
            location: "Goa, India",
            likesCount: 9821,
            commentsCount: 54,
            isLiked: false,
            createdAt: Date().addingTimeInterval(-2400)
        ),

        Post(
            id: "p9",
            user: MockUsers.users[4],
            imageURLs: [
                "https://picsum.photos/id/17/500/500",
                "https://picsum.photos/id/18/500/500",
                "https://picsum.photos/id/19/500/500"
            ],
            caption: "Weekend well spent 🏖️",
            location: "Maldives",
            likesCount: 22190,
            commentsCount: 184,
            isLiked: true,
            createdAt: Date().addingTimeInterval(-2700)
        ),

        Post(
            id: "p10",
            user: MockUsers.users[5],
            imageURLs: ["https://picsum.photos/id/20/500/500"],
            caption: "Less noise, more soul 🤍",
            location: nil,
            likesCount: 7643,
            commentsCount: 41,
            isLiked: false,
            createdAt: Date().addingTimeInterval(-3000)
        ),

        Post(
            id: "p11",
            user: MockUsers.users[6],
            imageURLs: ["https://picsum.photos/id/21/500/500"],
            caption: "Sunsets make everything better 🌇",
            location: "Mumbai, India",
            likesCount: 15420,
            commentsCount: 112,
            isLiked: true,
            createdAt: Date().addingTimeInterval(-3300)
        ),

        Post(
            id: "p12",
            user: MockUsers.users[7],
            imageURLs: ["https://picsum.photos/id/22/500/500"],
            caption: "Built with patience 🛠️",
            location: nil,
            likesCount: 6210,
            commentsCount: 29,
            isLiked: false,
            createdAt: Date().addingTimeInterval(-3600)
        ),

        Post(
            id: "p13",
            user: MockUsers.users[8],
            imageURLs: ["https://picsum.photos/id/23/500/500"],
            caption: "Morning coffee hits different ☕",
            location: "Bangalore, India",
            likesCount: 10345,
            commentsCount: 66,
            isLiked: true,
            createdAt: Date().addingTimeInterval(-3900)
        ),

        Post(
            id: "p14",
            user: MockUsers.users[1],
            imageURLs: ["https://picsum.photos/id/26/500/500"],
            caption: "Still learning, still growing 🌱",
            location: nil,
            likesCount: 8421,
            commentsCount: 51,
            isLiked: false,
            createdAt: Date().addingTimeInterval(-4200)
        ),

        Post(
            id: "p15",
            user: MockUsers.users[2],
            imageURLs: ["https://picsum.photos/id/27/500/500"],
            caption: "Peace looks good on me 😌",
            location: "Pondicherry",
            likesCount: 17654,
            commentsCount: 142,
            isLiked: true,
            createdAt: Date().addingTimeInterval(-4500)
        ),

        Post(
            id: "p16",
            user: MockUsers.users[3],
            imageURLs: ["https://picsum.photos/id/28/500/500"],
            caption: "Focused. Calm. Ready.",
            location: nil,
            likesCount: 5320,
            commentsCount: 23,
            isLiked: false,
            createdAt: Date().addingTimeInterval(-4800)
        ),

        Post(
            id: "p17",
            user: MockUsers.users[4],
            imageURLs: ["https://picsum.photos/id/29/500/500"],
            caption: "Golden hour magic ✨",
            location: "Jaipur, India",
            likesCount: 19987,
            commentsCount: 173,
            isLiked: true,
            createdAt: Date().addingTimeInterval(-5100)
        ),

        Post(
            id: "p18",
            user: MockUsers.users[5],
            imageURLs: ["https://picsum.photos/id/30/500/500"],
            caption: "Energy speaks louder than words ⚡",
            location: nil,
            likesCount: 6902,
            commentsCount: 37,
            isLiked: false,
            createdAt: Date().addingTimeInterval(-5400)
        ),

        Post(
            id: "p19",
            user: MockUsers.users[6],
            imageURLs: ["https://picsum.photos/id/31/500/500"],
            caption: "One step closer every day 🚀",
            location: nil,
            likesCount: 11564,
            commentsCount: 78,
            isLiked: true,
            createdAt: Date().addingTimeInterval(-5700)
        ),

        Post(
            id: "p20",
            user: MockUsers.users[7],
            imageURLs: ["https://picsum.photos/id/32/500/500"],
            caption: "Everything you want is on the other side of fear.",
            location: "Udaipur, India",
            likesCount: 24890,
            commentsCount: 210,
            isLiked: true,
            createdAt: Date().addingTimeInterval(-6000)
        )
    ]
}
