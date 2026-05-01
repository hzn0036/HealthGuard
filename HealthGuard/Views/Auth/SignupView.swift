//
//  SignupView.swift
//  HealthGuard
//
//  Created by Heather Nichols on 4/27/26.
//

import SwiftUI

struct SignupView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    
    var body: some View {
        ZStack {
           
            LinearGradient(colors: [.black, .teal.opacity(0.8)],
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing)
                .ignoresSafeArea()
            
            VStack(spacing: 25) {
                
                Spacer()
                
               
                VStack(spacing: 8) {
                    Image(systemName: "lasso.badge.sparkles")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 70, height: 70)
                        .foregroundStyle(.white)
                    
                    Text("Create Account")
                        .font(.system(size: 32, weight: .bold))
                        .foregroundStyle(.white)
                    
                    Text("Sign up to get personalized alerts")
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.8))
                }
                
                Spacer()
                
               
                VStack(spacing: 15) {
                    TextField("Email", text: $email)
                        .padding()
                        .background(.white.opacity(0.65))
                        .cornerRadius(12)
                        .foregroundStyle(.white)
                        .autocapitalization(.none)
                        .keyboardType(.emailAddress)
                    
                    SecureField("Password", text: $password)
                        .padding()
                        .background(.white.opacity(0.65))
                        .cornerRadius(12)
                        .foregroundStyle(.white)
                        .textContentType(.oneTimeCode)
                    
                    SecureField("Confirm Password", text: $confirmPassword)
                        .padding()
                        .background(.white.opacity(0.65))
                        .cornerRadius(12)
                        .foregroundStyle(.white)
                        .textContentType(.oneTimeCode)
                }
                .padding(.horizontal, 40)
                if !authViewModel.errorMessage.isEmpty {
                    Text(authViewModel.errorMessage)
                        .foregroundStyle(.red)
                        .font(.caption)
                        .padding(.horizontal, 40)
                }
                Button("Create Account") {
                    guard password == confirmPassword else {
                        authViewModel.errorMessage = "Passwords do not match"
                        return
                    }
                    Task {
                        await authViewModel.signup(email: email, password: password)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(.white)
                .foregroundStyle(.teal)
                .fontWeight(.semibold)
                .cornerRadius(12)
                .padding(.horizontal, 40)
                
                Spacer()
            }
        }
        .navigationBarBackButtonHidden(false)
    }
}

#Preview {
    SignupView()
        .environmentObject(AuthViewModel())
}
