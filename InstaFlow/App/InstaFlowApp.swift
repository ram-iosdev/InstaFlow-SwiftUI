//
//  InstaFlowApp.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import SwiftUI

@main
struct InstaFlowApp: App {

    @StateObject private var router = AppRouter()
    @StateObject private var theme = AppTheme()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(router)
                .environmentObject(theme)
        }
    }
}

