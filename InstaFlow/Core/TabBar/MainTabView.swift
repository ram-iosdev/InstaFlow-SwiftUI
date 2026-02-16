import SwiftUI

struct MainTabView: View {

    enum Tab {
        case feed
        case search
        case reels
        case activity
        case profile
    }

    @State private var selectedTab: Tab = .feed

    var body: some View {
        TabView(selection: $selectedTab) {

            // Feed
            FeedView()
                .tabItem {
                    Image(systemName: selectedTab == .feed ? "house.fill" : "house")
                }
                .tag(Tab.feed)

            // Search
            SearchView()
                .tabItem {
                    Image(systemName: selectedTab == .search ? "magnifyingglass.circle.fill" : "magnifyingglass")
                }
                .tag(Tab.search)

            // Reels
            ReelsView()
                .tabItem {
                    Image(systemName: selectedTab == .reels ? "play.square.fill" : "play.square")
                }
                .tag(Tab.reels)

            // Activity
            ActivityView()
                .tabItem {
                    Image(systemName: selectedTab == .activity ? "heart.fill" : "heart")
                }
                .tag(Tab.activity)

            // Profile
            ProfileView(user: MockUsers.currentUser)
                .tabItem {
                    Image(systemName: selectedTab == .profile ? "person.crop.circle.fill" : "person.crop.circle")
                }
                .tag(Tab.profile)
        }
        .accentColor(.igPrimaryText)
    }
}

#Preview {
    MainTabView()
        .environmentObject(AppTheme())
}
