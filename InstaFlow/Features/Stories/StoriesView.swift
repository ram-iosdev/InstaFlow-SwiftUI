//
//  StoriesView.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import SwiftUI

struct StoriesView: View {

    @StateObject private var viewModel = StoriesViewModel()

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 16) {

                ForEach(viewModel.stories) { story in
                    VStack(spacing: 6) {

                        Button {
                            viewModel.openStory(story)
                        } label: {
                            StoryRingView(
                                imageURL: story.user.profileImageURL,
                                isViewed: story.isViewed,
                                size: 64
                            )
                        }

                        Text(story.user.username)
                            .font(AppFonts.regular(size: 12))
                            .foregroundColor(.igPrimaryText)
                            .lineLimit(1)
                    }
                }
            }
            .padding(.horizontal, Constants.horizontalPadding)
            .padding(.vertical, 8)
        }
        .fullScreenCover(item: $viewModel.selectedStory) { story in
            StoryView(
                story: story,
                onClose: {
                    viewModel.closeStory()
                }
            )
        }
    }
}

#Preview {
    StoriesView()
        .environmentObject(AppTheme())
}
