//
//  RegisterViewModel.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import SwiftUI
import Combine

final class RegisterViewModel: ObservableObject {
    
    // MARK: - Input
    @Published var username: String = ""
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var confirmPassword: String = ""
    
    // MARK: - UI State
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var isRegistered: Bool = false
    
    // MARK: - Validation
    var isFormValid: Bool {
        !username.trimmed.isEmpty &&
        email.isValidEmail &&
        password.count >= 6 &&
        password == confirmPassword
    }
    
    // MARK: - Actions
    func register() {
        guard isFormValid else {
            errorMessage = "Please fill fields correctly"
            return
        }
        
        errorMessage = nil
        isLoading = true
        
        // Mock registeration (replace with API later)
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            self.isLoading = false
            self.isRegistered = true
        }
    }
}
