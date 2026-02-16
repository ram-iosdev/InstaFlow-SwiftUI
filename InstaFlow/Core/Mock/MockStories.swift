import Foundation

struct MockStories {

    static let stories: [Story] = [

        // Current user
        Story(
            id: "s1",
            user: MockUsers.currentUser,
            mediaURL: "https://picsum.photos/400/700?random=1",
            isVideo: false,
            isViewed: false,
            createdAt: Date()
        ),

        // Others
        Story(
            id: "s2",
            user: MockUsers.users[1],
            mediaURL: "https://picsum.photos/400/700?random=2",
            isVideo: false,
            isViewed: true,
            createdAt: Date().addingTimeInterval(-600)
        ),

        Story(
            id: "s3",
            user: MockUsers.users[2],
            mediaURL: "https://picsum.photos/400/700?random=3",
            isVideo: true,
            isViewed: false,
            createdAt: Date().addingTimeInterval(-900)
        ),

        Story(
            id: "s4",
            user: MockUsers.users[3],
            mediaURL: "https://picsum.photos/400/700?random=4",
            isVideo: false,
            isViewed: false,
            createdAt: Date().addingTimeInterval(-1200)
        ),

        Story(
            id: "s5",
            user: MockUsers.users[4],
            mediaURL: "https://picsum.photos/400/700?random=5",
            isVideo: true,
            isViewed: true,
            createdAt: Date().addingTimeInterval(-1500)
        ),

        Story(
            id: "s6",
            user: MockUsers.users[5],
            mediaURL: "https://picsum.photos/400/700?random=6",
            isVideo: false,
            isViewed: false,
            createdAt: Date().addingTimeInterval(-1800)
        ),

        Story(
            id: "s7",
            user: MockUsers.users[6],
            mediaURL: "https://picsum.photos/400/700?random=7",
            isVideo: true,
            isViewed: false,
            createdAt: Date().addingTimeInterval(-2100)
        ),

        Story(
            id: "s8",
            user: MockUsers.users[7],
            mediaURL: "https://picsum.photos/400/700?random=8",
            isVideo: false,
            isViewed: true,
            createdAt: Date().addingTimeInterval(-2400)
        ),

        Story(
            id: "s9",
            user: MockUsers.users[8],
            mediaURL: "https://picsum.photos/400/700?random=9",
            isVideo: false,
            isViewed: false,
            createdAt: Date().addingTimeInterval(-2700)
        ),

        Story(
            id: "s10",
            user: MockUsers.users[1],
            mediaURL: "https://picsum.photos/400/700?random=10",
            isVideo: true,
            isViewed: true,
            createdAt: Date().addingTimeInterval(-3000)
        ),

        Story(
            id: "s11",
            user: MockUsers.users[2],
            mediaURL: "https://picsum.photos/400/700?random=11",
            isVideo: false,
            isViewed: false,
            createdAt: Date().addingTimeInterval(-3300)
        ),

        Story(
            id: "s12",
            user: MockUsers.users[3],
            mediaURL: "https://picsum.photos/400/700?random=12",
            isVideo: true,
            isViewed: false,
            createdAt: Date().addingTimeInterval(-3600)
        ),

        Story(
            id: "s13",
            user: MockUsers.users[4],
            mediaURL: "https://picsum.photos/400/700?random=13",
            isVideo: false,
            isViewed: true,
            createdAt: Date().addingTimeInterval(-3900)
        ),

        Story(
            id: "s14",
            user: MockUsers.users[5],
            mediaURL: "https://picsum.photos/400/700?random=14",
            isVideo: true,
            isViewed: false,
            createdAt: Date().addingTimeInterval(-4200)
        ),

        Story(
            id: "s15",
            user: MockUsers.users[6],
            mediaURL: "https://picsum.photos/400/700?random=15",
            isVideo: false,
            isViewed: false,
            createdAt: Date().addingTimeInterval(-4500)
        ),

        Story(
            id: "s16",
            user: MockUsers.users[7],
            mediaURL: "https://picsum.photos/400/700?random=16",
            isVideo: true,
            isViewed: true,
            createdAt: Date().addingTimeInterval(-4800)
        ),

        Story(
            id: "s17",
            user: MockUsers.users[8],
            mediaURL: "https://picsum.photos/400/700?random=17",
            isVideo: false,
            isViewed: false,
            createdAt: Date().addingTimeInterval(-5100)
        ),

        Story(
            id: "s18",
            user: MockUsers.users[1],
            mediaURL: "https://picsum.photos/400/700?random=18",
            isVideo: true,
            isViewed: false,
            createdAt: Date().addingTimeInterval(-5400)
        ),

        Story(
            id: "s19",
            user: MockUsers.users[2],
            mediaURL: "https://picsum.photos/400/700?random=19",
            isVideo: false,
            isViewed: true,
            createdAt: Date().addingTimeInterval(-5700)
        ),

        Story(
            id: "s20",
            user: MockUsers.users[3],
            mediaURL: "https://picsum.photos/400/700?random=20",
            isVideo: true,
            isViewed: false,
            createdAt: Date().addingTimeInterval(-6000)
        )
    ]
}
