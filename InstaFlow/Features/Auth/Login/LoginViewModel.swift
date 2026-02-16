//
//  LoginViewModel.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import Foundation
import Combine

final class LoginViewModel: ObservableObject {
    
    // MARK: - Input
    @Published var username: String = ""
    @Published var password: String = ""
    
    // MARK: - UI State
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var isLoggedIn: Bool = false
    
    // MARK: - Validation
    var isFormValid: Bool {
        !username.trimmed.isEmpty && !password.trimmed.isEmpty
    }
    
    // MARK: - Actions
    func login() {
        guard isFormValid else {
            errorMessage = "Please enter username and password"
            return
        }
        
        errorMessage = nil
        isLoading = true
        
        // Mock login (replace with API later)
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            self.isLoading = false
            self.isLoggedIn = true
        }
    }

}
