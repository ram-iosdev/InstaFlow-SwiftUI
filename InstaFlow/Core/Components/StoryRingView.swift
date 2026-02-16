//
//  StoryRingView.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import SwiftUI

struct StoryRingView: View {
    
    let imageURL: String
    let isViewed: Bool
    let size: CGFloat
    
    var body: some View {
        ZStack {
            Circle()
                .stroke(
                    LinearGradient(colors: isViewed ? [.gray.opacity(0.4)] : [AppColors.storyGradientStart, AppColors.storyGradientEnd], startPoint: .topLeading, endPoint: .bottomTrailing
                                  ),
                    lineWidth: 3
                )
                .frame(width: size + 8, height: size + 8)
            
            ProfileImageView(imageURL: imageURL, size: size)
        }
    }
}

#Preview {
    StoryRingView(
        imageURL: "https://i.pravatar.cc/150",
        isViewed: false,
        size: 64
    )
}

