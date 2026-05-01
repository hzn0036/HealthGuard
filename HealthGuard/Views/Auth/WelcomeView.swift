//
//  WelcomeView.swift
//  HealthGuard
//
//  Created by Heather Nichols on 4/27/26.
//

import SwiftUI

struct WelcomeView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(colors: [.black, .teal.opacity(0.8)],
                               startPoint: .topLeading,
                               endPoint: .bottomTrailing)
                    .ignoresSafeArea()
                
                VStack(spacing: 30) {
                    Spacer()
                    
                    Image(systemName: "lasso.badge.sparkles")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 100, height: 100)
                        .foregroundStyle(.white)
                    
                    VStack(spacing: 8) {
                        Text("HealthGuard")
                            .font(.system(size: 40, weight: .bold))
                            .foregroundStyle(.white)
                        
                        Text("Your local health & safety dashboard")
                            .font(.subheadline)
                            .foregroundStyle(.white.opacity(0.8))
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }
                    
                    Spacer()
                    
                    VStack(spacing: 15) {
                        NavigationLink(destination: LoginView().environmentObject(authViewModel)) {
                            Text("Login")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(.white)
                                .foregroundStyle(.teal)
                                .fontWeight(.semibold)
                                .cornerRadius(12)
                        }
                        
                        NavigationLink(destination: SignupView().environmentObject(authViewModel)) {
                            Text("Create Account")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(.clear)
                                .foregroundStyle(.white)
                                .fontWeight(.semibold)
                                .cornerRadius(12)
                                .overlay(RoundedRectangle(cornerRadius: 12).stroke(.white, lineWidth: 2))
                        }
                        
                        Button("Continue as Guest") {
                            authViewModel.continueAsGuest()
                        }
                        .foregroundStyle(.white.opacity(0.7))
                        .padding(.top, 5)
                    }
                    .padding(.horizontal, 40)
                    
                    Spacer()
                }
            }
        }
    }
}

#Preview {
    WelcomeView()
        .environmentObject(AuthViewModel())
}
