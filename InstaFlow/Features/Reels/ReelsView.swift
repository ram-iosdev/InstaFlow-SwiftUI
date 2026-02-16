import SwiftUI

struct ReelsView: View {

    @StateObject private var viewModel = ReelsViewModel()

    var body: some View {
        GeometryReader { geo in
            ScrollView(.vertical, showsIndicators: false) {
                LazyVStack(spacing: 0) {
                    ForEach(viewModel.reels) { reel in
                        ReelPlayerView(reel: reel)
                            .frame(width: geo.size.width,
                                   height: geo.size.height)
                    }
                }
            }
            .ignoresSafeArea()
            .background(Color.black)
        }
    }
}

#Preview {
    ReelsView()
        .environmentObject(AppTheme())
}
