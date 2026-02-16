import SwiftUI
import AVKit

struct ReelPlayerView: View {

    let reel: Reel

    @State private var player: AVPlayer?
    @State private var isLiked: Bool
    @State private var playbackObserver: NSObjectProtocol?

    init(reel: Reel) {
        self.reel = reel
        _isLiked = State(initialValue: reel.isLiked)
    }

    var body: some View {
        ZStack {

            // Video
            if let player = player {
                VideoPlayer(player: player)
                    .ignoresSafeArea()
                    .onAppear {
                        startPlayback()
                    }
                    .onDisappear {
                        stopPlayback()
                    }
            }

            // Overlay UI
            VStack {

                Spacer()

                HStack(alignment: .bottom) {

                    // Caption
                    VStack(alignment: .leading, spacing: 8) {
                        Text("@\(reel.user.username)")
                            .font(AppFonts.semibold(size: 14))
                            .foregroundColor(.white)

                        if let caption = reel.caption {
                            Text(caption)
                                .font(AppFonts.regular(size: 13))
                                .foregroundColor(.white)
                                .lineLimit(2)
                        }
                    }

                    Spacer()

                    // Actions
                    VStack(spacing: 20) {

                        Button {
                            isLiked.toggle()
                            HapticManager.impact()
                        } label: {
                            Image(systemName: isLiked ? "heart.fill" : "heart")
                                .font(.system(size: 26))
                                .foregroundColor(isLiked ? .red : .white)
                        }

                        Text("\(reel.likesCount)")
                            .foregroundColor(.white)
                            .font(.system(size: 12))

                        Image(systemName: "bubble.right")
                            .font(.system(size: 24))
                            .foregroundColor(.white)

                        Image(systemName: "paperplane")
                            .font(.system(size: 24))
                            .foregroundColor(.white)
                    }
                }
                .padding()
            }
        }
        .onAppear {
            setupPlayerIfNeeded()
        }
    }

    // MARK: - Player Lifecycle

    private func setupPlayerIfNeeded() {
        guard player == nil, let url = URL(string: reel.videoURL) else { return }
        player = AVPlayer(url: url)
        player?.actionAtItemEnd = .none
    }

    private func startPlayback() {
        guard let player else { return }

        player.play()

        playbackObserver = NotificationCenter.default.addObserver(
            forName: .AVPlayerItemDidPlayToEndTime,
            object: player.currentItem,
            queue: .main
        ) { _ in
            player.seek(to: .zero)
            player.play()
        }
    }

    private func stopPlayback() {
        player?.pause()

        if let observer = playbackObserver {
            NotificationCenter.default.removeObserver(observer)
            playbackObserver = nil
        }
    }
}

#Preview {
    ReelPlayerView(
        reel: MockReels.reels.first!
    )
    .environmentObject(AppTheme())
}
