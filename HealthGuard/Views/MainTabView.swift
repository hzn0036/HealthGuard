//
//  MainTabView.swift
//  HealthGuard
//
//  Created by Heather Nichols on 4/27/26.
//

import SwiftUI

struct MainTabView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    var body: some View {
        TabView {
            WaterView()
                .tabItem {
                    Label("Water", systemImage: "drop.fill")
                }
            
            WaterwaysView()
                .tabItem {
                    Label("Waterways", systemImage: "water.waves")
                }
            
            RecallsView()
                .tabItem {
                    Label("Recalls", systemImage: "exclamationmark.triangle.fill")
                }
            
           
            EnvironmentView()
                .tabItem {
                    Label("Environment", systemImage: "leaf.fill")
                }
                    if authViewModel.isLoggedIn {
                                    DashboardView()
                                        .tabItem {
                                            Label("Dashboard", systemImage: "person.circle.fill")
                                        }
                                }
                            }
                            .tint(.teal)
                        }
                    }

                    #Preview {
                        MainTabView()
                            .environmentObject(AuthViewModel())
                    }
