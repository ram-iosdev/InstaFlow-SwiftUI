import Foundation

struct MockReels {

    static let reels: [Reel] = [

        Reel(
            id: "r1",
            user: MockUsers.users[1],
            videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
            caption: "City vibes 🌆",
            likesCount: 120_000,
            commentsCount: 890,
            sharesCount: 320,
            isLiked: false,
            createdAt: Date().addingTimeInterval(-300)
        ),

        Reel(
            id: "r2",
            user: MockUsers.users[2],
            videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4",
            caption: "Just vibes 🎶",
            likesCount: 98_000,
            commentsCount: 540,
            sharesCount: 210,
            isLiked: true,
            createdAt: Date().addingTimeInterval(-600)
        ),

        Reel(
            id: "r3",
            user: MockUsers.users[3],
            videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/Sintel.mp4",
            caption: "Lost in the moment ✨",
            likesCount: 76_000,
            commentsCount: 410,
            sharesCount: 180,
            isLiked: false,
            createdAt: Date().addingTimeInterval(-900)
        ),

        Reel(
            id: "r4",
            user: MockUsers.users[4],
            videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/TearsOfSteel.mp4",
            caption: "Night energy 🌙",
            likesCount: 143_000,
            commentsCount: 1_020,
            sharesCount: 390,
            isLiked: true,
            createdAt: Date().addingTimeInterval(-1200)
        ),

        Reel(
            id: "r5",
            user: MockUsers.users[5],
            videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4",
            caption: "Ride the wave 🌊",
            likesCount: 64_000,
            commentsCount: 300,
            sharesCount: 120,
            isLiked: false,
            createdAt: Date().addingTimeInterval(-1500)
        ),

        Reel(
            id: "r6",
            user: MockUsers.users[6],
            videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4",
            caption: "Fuel your fire 🔥",
            likesCount: 89_000,
            commentsCount: 470,
            sharesCount: 200,
            isLiked: true,
            createdAt: Date().addingTimeInterval(-1800)
        ),

        Reel(
            id: "r7",
            user: MockUsers.users[7],
            videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerEscapes.mp4",
            caption: "Escape the noise 🎧",
            likesCount: 52_000,
            commentsCount: 260,
            sharesCount: 95,
            isLiked: false,
            createdAt: Date().addingTimeInterval(-2100)
        ),

        Reel(
            id: "r8",
            user: MockUsers.users[8],
            videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerFun.mp4",
            caption: "Fun hits different 😄",
            likesCount: 111_000,
            commentsCount: 620,
            sharesCount: 280,
            isLiked: true,
            createdAt: Date().addingTimeInterval(-2400)
        ),

        Reel(
            id: "r9",
            user: MockUsers.users[1],
            videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4",
            caption: "Momentum matters 🚀",
            likesCount: 71_000,
            commentsCount: 350,
            sharesCount: 150,
            isLiked: false,
            createdAt: Date().addingTimeInterval(-2700)
        ),

        Reel(
            id: "r10",
            user: MockUsers.users[2],
            videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4",
            caption: "Keep pushing 💪",
            likesCount: 135_000,
            commentsCount: 870,
            sharesCount: 330,
            isLiked: true,
            createdAt: Date().addingTimeInterval(-3000)
        ),

        Reel(
            id: "r11",
            user: MockUsers.users[3],
            videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4",
            caption: "Dream louder 🌌",
            likesCount: 68_000,
            commentsCount: 290,
            sharesCount: 140,
            isLiked: false,
            createdAt: Date().addingTimeInterval(-3300)
        ),

        Reel(
            id: "r12",
            user: MockUsers.users[4],
            videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/Sintel.mp4",
            caption: "Focus creates magic 🎯",
            likesCount: 149_000,
            commentsCount: 1_100,
            sharesCount: 420,
            isLiked: true,
            createdAt: Date().addingTimeInterval(-3600)
        ),

        Reel(
            id: "r13",
            user: MockUsers.users[5],
            videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/TearsOfSteel.mp4",
            caption: "Stay sharp ⚡",
            likesCount: 59_000,
            commentsCount: 240,
            sharesCount: 100,
            isLiked: false,
            createdAt: Date().addingTimeInterval(-3900)
        ),

        Reel(
            id: "r14",
            user: MockUsers.users[6],
            videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
            caption: "Built different 😎",
            likesCount: 128_000,
            commentsCount: 910,
            sharesCount: 360,
            isLiked: true,
            createdAt: Date().addingTimeInterval(-4200)
        ),

        Reel(
            id: "r15",
            user: MockUsers.users[7],
            videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerEscapes.mp4",
            caption: "Silence is power 🤍",
            likesCount: 47_000,
            commentsCount: 210,
            sharesCount: 80,
            isLiked: false,
            createdAt: Date().addingTimeInterval(-4500)
        ),

        Reel(
            id: "r16",
            user: MockUsers.users[8],
            videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerFun.mp4",
            caption: "Joy in motion ✨",
            likesCount: 116_000,
            commentsCount: 670,
            sharesCount: 290,
            isLiked: true,
            createdAt: Date().addingTimeInterval(-4800)
        ),

        Reel(
            id: "r17",
            user: MockUsers.users[1],
            videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4",
            caption: "Progress over perfection 🔁",
            likesCount: 73_000,
            commentsCount: 330,
            sharesCount: 160,
            isLiked: false,
            createdAt: Date().addingTimeInterval(-5100)
        ),

        Reel(
            id: "r18",
            user: MockUsers.users[2],
            videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/Sintel.mp4",
            caption: "One step ahead 👣",
            likesCount: 141_000,
            commentsCount: 980,
            sharesCount: 400,
            isLiked: true,
            createdAt: Date().addingTimeInterval(-5400)
        ),

        Reel(
            id: "r19",
            user: MockUsers.users[3],
            videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
            caption: "Flow state activated 🌊",
            likesCount: 66_000,
            commentsCount: 280,
            sharesCount: 130,
            isLiked: false,
            createdAt: Date().addingTimeInterval(-5700)
        ),

        Reel(
            id: "r20",
            user: MockUsers.users[4],
            videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/TearsOfSteel.mp4",
            caption: "End strong 💥",
            likesCount: 158_000,
            commentsCount: 1_240,
            sharesCount: 460,
            isLiked: true,
            createdAt: Date().addingTimeInterval(-6000)
        )
    ]
}
