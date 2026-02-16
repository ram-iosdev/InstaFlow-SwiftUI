//
//  RootView.swift
//  InstaFlow
//
//  Created by LM10 on 12/02/26.
//

import SwiftUI

struct RootView: View {

    @EnvironmentObject var router: AppRouter

    var body: some View {
        Group {
            switch router.route {
            case .login:
                LoginView()

            case .main:
                MainTabView()

            case .splash:
                SplashView()
            }
        }
    }
}
