//
//  AppRouter.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import SwiftUI
import Combine

final class AppRouter: ObservableObject {

    // MARK: - App Flow
    enum Route {
        case splash
        case login
        case main
    }

    @Published var route: Route = .login

    // MARK: - Navigation Actions
    func showLogin() {
        route = .login
    }

    func showMainApp() {
        route = .main
    }

    func logout() {
        route = .login
    }
}
