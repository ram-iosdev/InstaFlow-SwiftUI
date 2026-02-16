import SwiftUI

struct LiveCameraView: View {

    @StateObject private var viewModel = LiveViewModel()

    var body: some View {
        ZStack {

            Color.black.ignoresSafeArea()

            VStack {

                Spacer()

                Text("Ready to go Live?")
                    .font(AppFonts.semibold(size: 20))
                    .foregroundColor(.white)

                Text("Your followers will be notified")
                    .font(AppFonts.regular(size: 14))
                    .foregroundColor(.gray)

                Spacer()

                Button {
                    viewModel.startLive()
                } label: {
                    Text("Go Live")
                        .font(AppFonts.semibold(size: 16))
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.red)
                        .cornerRadius(10)
                }
                .padding(.horizontal, 40)
                .padding(.bottom, 40)
            }
        }
        .fullScreenCover(isPresented: $viewModel.isLive) {
            LiveStreamView(viewModel: viewModel)
        }
    }
}

#Preview {
    LiveCameraView()
}
