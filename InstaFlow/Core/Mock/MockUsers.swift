import Foundation

struct MockUsers {

    // MARK: - Current User
    static let currentUser = User(
        id: "1",
        username: "jacob_w",
        fullName: "Jacob West",
        profileImageURL: "https://i.pravatar.cc/150?img=1",
        bio: "Digital goodies designer @pixsellz",
        website: "https://pixsellz.com",
        postsCount: 54,
        followersCount: 834,
        followingCount: 162,
        isVerified: false,
        isPrivate: false
    )

    // MARK: - Other Users
    static let users: [User] = [
        currentUser,

        User(
            id: "2",
            username: "karennne",
            fullName: "Karen Smith",
            profileImageURL: "https://i.pravatar.cc/150?img=2",
            bio: "Design. Travel. Coffee ☕",
            website: nil,
            postsCount: 120,
            followersCount: 1200,
            followingCount: 321,
            isVerified: true,
            isPrivate: false
        ),

        User(
            id: "3",
            username: "zackjohn",
            fullName: "Zack John",
            profileImageURL: "https://i.pravatar.cc/150?img=3",
            bio: "Living one frame at a time 🎥",
            website: nil,
            postsCount: 88,
            followersCount: 640,
            followingCount: 410,
            isVerified: false,
            isPrivate: false
        ),

        User(
            id: "4",
            username: "kieron_d",
            fullName: "Kieron Davis",
            profileImageURL: "https://i.pravatar.cc/150?img=4",
            bio: "Minimalist | Creator",
            website: nil,
            postsCount: 65,
            followersCount: 980,
            followingCount: 290,
            isVerified: false,
            isPrivate: false
        ),

        User(
            id: "5",
            username: "craig_love",
            fullName: "Craig Love",
            profileImageURL: "https://i.pravatar.cc/150?img=5",
            bio: "Music & moments 🎶",
            website: nil,
            postsCount: 143,
            followersCount: 2150,
            followingCount: 510,
            isVerified: true,
            isPrivate: false
        ),

        User(
            id: "6",
            username: "joshua_l",
            fullName: "Joshua Lee",
            profileImageURL: "https://i.pravatar.cc/150?img=6",
            bio: "Exploring cities 🌍",
            website: nil,
            postsCount: 94,
            followersCount: 1320,
            followingCount: 380,
            isVerified: false,
            isPrivate: false
        ),

        User(
            id: "7",
            username: "amanda_design",
            fullName: "Amanda Brown",
            profileImageURL: "https://i.pravatar.cc/150?img=7",
            bio: "UI/UX Designer 🎨",
            website: "https://amandadesign.io",
            postsCount: 210,
            followersCount: 3250,
            followingCount: 612,
            isVerified: true,
            isPrivate: false
        ),

        User(
            id: "8",
            username: "photo.master",
            fullName: "Leo Martin",
            profileImageURL: "https://i.pravatar.cc/150?img=8",
            bio: "Photography is my therapy 📸",
            website: nil,
            postsCount: 180,
            followersCount: 2870,
            followingCount: 455,
            isVerified: false,
            isPrivate: false
        ),

        User(
            id: "9",
            username: "marine_bio",
            fullName: "Maya Fernandez",
            profileImageURL: "https://i.pravatar.cc/150?img=9",
            bio: "Ocean life researcher 🌊",
            website: nil,
            postsCount: 76,
            followersCount: 910,
            followingCount: 240,
            isVerified: false,
            isPrivate: false
        ),

        User(
            id: "10",
            username: "martini_rond",
            fullName: "Martin Rondeau",
            profileImageURL: "https://i.pravatar.cc/150?img=10",
            bio: "Travel. Create. Repeat ✈️",
            website: nil,
            postsCount: 132,
            followersCount: 1740,
            followingCount: 389,
            isVerified: false,
            isPrivate: false
        ),

        User(
            id: "11",
            username: "maxjacobson",
            fullName: "Max Jacobson",
            profileImageURL: "https://i.pravatar.cc/150?img=11",
            bio: "Product thinker 🧠",
            website: nil,
            postsCount: 57,
            followersCount: 620,
            followingCount: 198,
            isVerified: false,
            isPrivate: false
        ),

        User(
            id: "12",
            username: "mis_potter",
            fullName: "Emily Potter",
            profileImageURL: "https://i.pravatar.cc/150?img=12",
            bio: "Art & ceramics ✨",
            website: nil,
            postsCount: 98,
            followersCount: 880,
            followingCount: 260,
            isVerified: false,
            isPrivate: false
        ),

        User(
            id: "13",
            username: "m_humphrey",
            fullName: "Michael Humphrey",
            profileImageURL: "https://i.pravatar.cc/150?img=13",
            bio: "Tech + lifestyle ⚙️",
            website: nil,
            postsCount: 110,
            followersCount: 1340,
            followingCount: 402,
            isVerified: false,
            isPrivate: false
        ),

        User(
            id: "14",
            username: "jammmie_",
            fullName: "Jamie Clark",
            profileImageURL: "https://i.pravatar.cc/150?img=14",
            bio: "Creative chaos 🎭",
            website: nil,
            postsCount: 67,
            followersCount: 540,
            followingCount: 330,
            isVerified: false,
            isPrivate: false
        ),

        User(
            id: "15",
            username: "parker_22",
            fullName: "Parker Wilson",
            profileImageURL: "https://i.pravatar.cc/150?img=15",
            bio: "Sports & discipline 🏋️",
            website: nil,
            postsCount: 145,
            followersCount: 1890,
            followingCount: 610,
            isVerified: false,
            isPrivate: false
        ),

        User(
            id: "16",
            username: "andrewww_",
            fullName: "Andrew Scott",
            profileImageURL: "https://i.pravatar.cc/150?img=16",
            bio: "Startup life 🚀",
            website: nil,
            postsCount: 82,
            followersCount: 970,
            followingCount: 288,
            isVerified: false,
            isPrivate: false
        ),

        User(
            id: "17",
            username: "jamie.franco",
            fullName: "Jamie Franco",
            profileImageURL: "https://i.pravatar.cc/150?img=17",
            bio: "Filmmaker & editor 🎬",
            website: nil,
            postsCount: 69,
            followersCount: 830,
            followingCount: 245,
            isVerified: false,
            isPrivate: false
        ),

        User(
            id: "18",
            username: "s.khasanov_",
            fullName: "Said Khasanov",
            profileImageURL: "https://i.pravatar.cc/150?img=18",
            bio: "Moments in motion 📷",
            website: nil,
            postsCount: 101,
            followersCount: 1120,
            followingCount: 375,
            isVerified: false,
            isPrivate: false
        ),

        User(
            id: "19",
            username: "asif.codes",
            fullName: "Asif Rahman",
            profileImageURL: "https://i.pravatar.cc/150?img=19",
            bio: "iOS Developer ",
            website: "https://github.com/asifcodes",
            postsCount: 44,
            followersCount: 690,
            followingCount: 180,
            isVerified: false,
            isPrivate: false
        ),

        User(
            id: "20",
            username: "neha_creates",
            fullName: "Neha Patel",
            profileImageURL: "https://i.pravatar.cc/150?img=20",
            bio: "Content creator ✨",
            website: nil,
            postsCount: 158,
            followersCount: 2480,
            followingCount: 530,
            isVerified: true,
            isPrivate: false
        )
    ]
}
