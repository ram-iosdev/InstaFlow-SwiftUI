import SwiftUI

struct LiveStreamView: View {

    @ObservedObject var viewModel: LiveViewModel
    @Environment(\.dismiss) private var dismiss

    @State private var commentText: String = ""

    var body: some View {
        ZStack {

            // Fake camera background
            Color.black.ignoresSafeArea()

            VStack {

                // Top bar
                HStack {
                    Text("LIVE")
                        .font(AppFonts.semibold(size: 12))
                        .padding(6)
                        .background(Color.red)
                        .cornerRadius(6)
                        .foregroundColor(.white)

                    Text("\(viewModel.viewersCount)")
                        .foregroundColor(.white)
                        .font(AppFonts.regular(size: 12))

                    Spacer()

                    Button {
                        viewModel.endLive()
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                            .foregroundColor(.white)
                            .padding(8)
                    }
                }
                .padding()

                Spacer()

                // Comments
                VStack(alignment: .leading, spacing: 6) {
                    ForEach(viewModel.comments, id: \.self) { comment in
                        Text(comment)
                            .font(AppFonts.regular(size: 13))
                            .foregroundColor(.white)
                    }
                }
                .padding(.horizontal)

                // Comment input
                HStack {
                    TextField("Comment...", text: $commentText)
                        .padding(10)
                        .background(Color.white.opacity(0.2))
                        .cornerRadius(20)
                        .foregroundColor(.white)

                    Button("Send") {
                        viewModel.addComment(commentText)
                        commentText = ""
                    }
                    .foregroundColor(.white)
                }
                .padding()
            }
        }
    }
}

#Preview {
    LiveStreamView(viewModel: LiveViewModel())
}
