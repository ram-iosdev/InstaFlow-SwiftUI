//
//  PostActionView.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import SwiftUI

struct PostActionView: View {
    
    let isLiked: Bool
    let likeAction: () -> Void
    let commentAction: () -> Void
    let shareAction: () -> Void
    
    var body: some View {
        HStack(spacing: 16) {
            Button(action: {
                HapticManager.impact()
                likeAction()
            }) {
                Image(systemName: isLiked ? "heart.fill" : "heart")
                    .foregroundStyle(isLiked ? .red : .igPrimaryText)
            }
            
            Button(action: commentAction) {
                Image(systemName: "bubble.right")
            }
            
            Button(action: shareAction) {
                Image(systemName: "paperplane")
            }
            
            Spacer()
        }
        .font(.system(size: 22))
    }
}

#Preview {
    PostActionView(
        isLiked: true,
        likeAction: {
            print("Liked")
        },
        commentAction: {
            print("Comment tapped")
        },
        shareAction: {
            print("Share tapped")
        }
    )
    .padding()
}

