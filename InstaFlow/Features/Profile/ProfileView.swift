import SwiftUI

struct ProfileView: View {

    @StateObject private var viewModel: ProfileViewModel

    init(user: User) {
        _viewModel = StateObject(
            wrappedValue: ProfileViewModel(user: user)
        )
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {

                    ProfileHeaderView(user: viewModel.user)

                    Divider()

                    ProfileGridView(posts: viewModel.posts)
                }
            }
            .navigationTitle(viewModel.user.username)
            .navigationBarTitleDisplayMode(.inline)
            .background(Color.igBackground)
        }
    }
}

#Preview {
    ProfileView(user: MockUsers.currentUser)
        .environmentObject(AppTheme())
}
