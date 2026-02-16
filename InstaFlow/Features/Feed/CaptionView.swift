//
//  CaptionView.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import SwiftUI

struct CaptionView: View {

    let username: String
    let caption: String

    var body: some View {
        Text(attributedCaption)
            .lineLimit(2)
    }

    private var attributedCaption: AttributedString {
        var result = AttributedString("\(username) \(caption)")

        if let range = result.range(of: username) {
            result[range].font = .system(size: 14, weight: .semibold)
        }

        if let range = result.range(of: caption) {
            result[range].font = .system(size: 14, weight: .regular)
        }

        result.foregroundColor = .igPrimaryText
        return result
    }
}

#Preview {
    CaptionView(
        username: "lm10",
        caption: "Building InstaFlow with SwiftUI 🚀"
    )
    .padding()
}

