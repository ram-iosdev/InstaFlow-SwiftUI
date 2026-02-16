//
//  RegisterView.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import SwiftUI

struct RegisterView: View {
    
    @StateObject private var viewModel = RegisterViewModel()
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack(spacing: 20) {
            Spacer()
            
            // Logo
            Image("logo_instaflow")
                .resizable()
                .scaledToFit()
                .frame(width: 100)
            
            // Username
            TextField("Username", text: $viewModel.username)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .padding()
                .background(Color.igSecondaryBackground)
                .cornerRadius(Constants.cornerRadius)
            
            // Email
            TextField("Email", text: $viewModel.email)
                .keyboardType(.emailAddress)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .padding()
                .background(Color.igSecondaryBackground)
                .cornerRadius(Constants.cornerRadius)
            
            // Password
            SecureField("Password", text: $viewModel.password)
                .padding()
                .background(Color.igSecondaryBackground)
                .cornerRadius(Constants.cornerRadius)
            
            // ConfirmPassword
            SecureField("Confirm Password", text: $viewModel.confirmPassword)
                .padding()
                .background(Color.igSecondaryBackground)
                .cornerRadius(Constants.cornerRadius)
            
            // Error
            if let error = viewModel.errorMessage {
                Text(error)
                    .font(AppFonts.regular(size: 13))
                    .foregroundColor(.red)
            }
            
            // Register Button
            Button {
                viewModel.register()
            } label: {
                if viewModel.isLoading {
                    ProgressView()
                        .tint(.white)
                } else {
                    Text("Sign up")
                        .font(AppFonts.semibold(size: 16))
                }
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(viewModel.isFormValid ? Color.igBlue : Color.gray)
            .foregroundColor(.white)
            .cornerRadius(Constants.cornerRadius)
            .disabled(!viewModel.isFormValid || viewModel.isLoading)
            
            Spacer()
            
            Divider()
            
            // Login redirect
            HStack {
                Text("Already have an account?")
                    .font(AppFonts.regular(size: 13))
                
                Button("Log in") {
                    dismiss()
                }
                .font(AppFonts.semibold(size: 13))
                .foregroundColor(.igBlue)
            }
            .padding(.bottom, 16)
        }
        .padding(.horizontal, Constants.horizontalPadding)
        .background(Color.igBackground)
        .ignoresSafeArea(.keyboard)
        .fullScreenCover(isPresented: $viewModel.isRegistered) {
            MainTabView()
        }
    }
}

#Preview {
    RegisterView()
        .environmentObject(AppTheme())
}
