//
//  Constants.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import SwiftUI

enum Constants {

    // MARK: - App
    static let appName = "InstaFlow"
    static let appVersion = "1.0"

    // MARK: - Layout
    static let cornerRadius: CGFloat = 12
    static let horizontalPadding: CGFloat = 16
    static let verticalPadding: CGFloat = 12

    // MARK: - Animation
    static let defaultAnimation: Animation = .easeInOut(duration: 0.25)

    // MARK: - Network
    static let requestTimeout: Double = 30

    // MARK: - URLs (Mock / API)
    static let baseURL = "https://api.instaflow.app"
}
