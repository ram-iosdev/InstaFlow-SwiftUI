//
//  LoginView.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import SwiftUI

struct LoginView: View {

    @StateObject private var viewModel = LoginViewModel()

    var body: some View {
        VStack(spacing: 24) {

            Spacer()

            // Logo
            Image("logo_instaflow")
                .resizable()
                .scaledToFit()
                .frame(width: 120)

            // Username
            TextField("Username", text: $viewModel.username)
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

            // Error
            if let error = viewModel.errorMessage {
                Text(error)
                    .font(AppFonts.regular(size: 13))
                    .foregroundColor(.red)
            }

            // Login Button
            Button {
                viewModel.login()
            } label: {
                if viewModel.isLoading {
                    ProgressView()
                        .tint(.white)
                } else {
                    Text("Log in")
                        .font(AppFonts.semibold(size: 16))
                }
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(viewModel.isFormValid ? Color.igBlue : Color.gray)
            .foregroundColor(.white)
            .cornerRadius(Constants.cornerRadius)
            .disabled(!viewModel.isFormValid || viewModel.isLoading)

            // Forgot Password
            Button("Forgot password?") { }
                .font(AppFonts.regular(size: 13))
                .foregroundColor(.igBlue)

            Spacer()

            Divider()

            // Sign up
            HStack {
                Text("Don’t have an account?")
                    .font(AppFonts.regular(size: 13))

                Button("Sign up.") { }
                    .font(AppFonts.semibold(size: 13))
                    .foregroundColor(.igBlue)
            }
            .padding(.bottom, 16)
        }
        .padding(.horizontal, Constants.horizontalPadding)
        .background(Color.igBackground)
        .ignoresSafeArea(.keyboard)
        .fullScreenCover(isPresented: $viewModel.isLoggedIn) {
            MainTabView()
        }
    }
}

#Preview {
    LoginView()
        .environmentObject(AppTheme())
}

