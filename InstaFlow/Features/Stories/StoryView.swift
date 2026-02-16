import SwiftUI

struct StoryView: View {

    let story: Story
    let onClose: () -> Void

    @Environment(\.dismiss) private var dismiss
    @State private var progress: CGFloat = 0

    var body: some View {
        ZStack(alignment: .top) {

            // Background media
            AsyncImage(url: URL(string: story.mediaURL)) { image in
                image
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()
            } placeholder: {
                Color.black.ignoresSafeArea()
            }

            VStack {

                // Progress bar
                ProgressView(value: progress, total: 1)
                    .tint(.white)
                    .padding(.horizontal)
                    .padding(.top, 50)

                // Header
                HStack {
                    ProfileImageView(
                        imageURL: story.user.profileImageURL,
                        size: 32
                    )

                    Text(story.user.username)
                        .font(AppFonts.semibold(size: 14))
                        .foregroundColor(.white)

                    Spacer()

                    Button {
                        closeStory()
                    } label: {
                        Image(systemName: "xmark")
                            .foregroundColor(.white)
                            .padding(8)
                    }
                }
                .padding(.horizontal)
                .padding(.top, 8)

                Spacer()
            }
        }
        .onAppear {
            startProgress()
        }
        .onTapGesture {
            closeStory()
        }
    }

    // MARK: - Helpers
    private func startProgress() {
        withAnimation(.linear(duration: 5)) {
            progress = 1
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
            closeStory()
        }
    }

    private func closeStory() {
        dismiss()
        onClose()
    }
}

#Preview {
    StoryView(
        story: MockStories.stories.first!,
        onClose: {}
    )
    .environmentObject(AppTheme())
}
