//
//  AppFonts.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import SwiftUI

enum AppFonts {

    static func regular(size: CGFloat) -> Font {
        .system(size: size, weight: .regular)
    }

    static func medium(size: CGFloat) -> Font {
        .system(size: size, weight: .medium)
    }

    static func semibold(size: CGFloat) -> Font {
        .system(size: size, weight: .semibold)
    }

    static func bold(size: CGFloat) -> Font {
        .system(size: size, weight: .bold)
    }
}
