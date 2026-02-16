//
//  ProfileHeaderView.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import SwiftUI

struct ProfileHeaderView: View {

    let user: User

    var body: some View {
        VStack(spacing: 12) {

            // Top section
            HStack {

                ProfileImageView(
                    imageURL: user.profileImageURL,
                    size: 80
                )

                Spacer()

                HStack(spacing: 20) {
                    statView(count: user.postsCount, title: "Posts")
                    statView(count: user.followersCount, title: "Followers")
                    statView(count: user.followingCount, title: "Following")
                }
            }

            // Bio
            VStack(alignment: .leading, spacing: 4) {
                Text(user.fullName)
                    .font(AppFonts.semibold(size: 14))

                if let bio = user.bio {
                    Text(bio)
                        .font(AppFonts.regular(size: 13))
                }

                if let website = user.website {
                    Text(website)
                        .font(AppFonts.regular(size: 13))
                        .foregroundColor(.igBlue)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            // Edit profile
            Button("Edit Profile") {}
                .font(AppFonts.semibold(size: 14))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 6)
                .background(Color.igSecondaryBackground)
                .cornerRadius(8)
        }
        .padding(.horizontal)
    }

    private func statView(count: Int, title: String) -> some View {
        VStack {
            Text("\(count)")
                .font(AppFonts.semibold(size: 16))
            Text(title)
                .font(AppFonts.regular(size: 12))
                .foregroundColor(.igSecondaryText)
        }
    }
}


#Preview {
    ProfileHeaderView(user: MockUsers.currentUser)
        .environmentObject(AppTheme())
}

