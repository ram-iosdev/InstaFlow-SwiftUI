//
//  EmptyStateView.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import SwiftUI

struct EmptyStateView: View {
    
    let title: String
    let message: String
    let systemImage: String
    
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: systemImage)
                .font(.system(size: 40))
                .foregroundColor(.igSecondaryText)
            
            Text(title)
                .font(AppFonts.semibold(size: 16))
            
            Text(message)
                .font(AppFonts.regular(size: 14))
                .foregroundColor(.igSecondaryText)
                .multilineTextAlignment(.center)
        }
        .padding()
    }
}

#Preview {
    EmptyStateView(
        title: "No Posts Yet",
        message: "When you share photos, they’ll appear here.",
        systemImage: "photo.on.rectangle"
    )
    .padding()
}
