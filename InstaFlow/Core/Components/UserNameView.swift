//
//  UserNameView.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import SwiftUI

struct UserNameView: View {
    
    let username: String
    let isVerified: Bool
    
    var body: some View {
        HStack(spacing: 4) {
            Text(username)
                .font(AppFonts.semibold(size: 14))
                .foregroundColor(.igPrimaryText)
            
            if isVerified {
                Image(systemName: "checkmark.seal.fill")
                    .font(.system(size: 12))
                    .foregroundStyle(.blue)
            }
        }
    }
}

#Preview {
    UserNameView(
        username: "leo",
        isVerified: true
    )
    .padding()
}

