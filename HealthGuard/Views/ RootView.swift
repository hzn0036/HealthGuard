//
//   RootView.swift
//  HealthGuard
//
//  Created by Heather Nichols on 4/28/26.
//

import SwiftUI

struct RootView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    
    var body: some View {
        if authViewModel.isLoggedIn || authViewModel.isGuest {
            MainTabView()
                .environmentObject(authViewModel)
        } else {
            WelcomeView()
                .environmentObject(authViewModel)
        }
    }
}

#Preview {
    RootView()
        .environmentObject(AuthViewModel())
}

