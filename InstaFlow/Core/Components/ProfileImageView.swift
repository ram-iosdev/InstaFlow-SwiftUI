//
//  ProfileImageView.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import SwiftUI

struct ProfileImageView: View {
    
    let imageURL: String
    let size: CGFloat
    
    var body: some View {
        AsyncImage(url: URL(string: imageURL)) {image in
        image
                .resizable()
                .scaledToFill()
        } placeholder: {
            Image("placeholder_profile")
                .resizable()
                .scaledToFill()
        }
        .frame(width: size, height: size)
        .clipShape(Circle())
    }
}

#Preview {
    ProfileImageView(
        imageURL: "https://i.pravatar.cc/300",
        size: 64
    )
}
