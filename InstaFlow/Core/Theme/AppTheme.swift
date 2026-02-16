//
//  AppTheme.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import SwiftUI
import Combine

final class AppTheme: ObservableObject {

    @Published var isDarkMode: Bool = false

    func toggleTheme() {
        isDarkMode.toggle()
    }

    var colorScheme: ColorScheme {
        isDarkMode ? .dark : .light
    }
}
