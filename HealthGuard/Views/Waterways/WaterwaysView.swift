//
//  WaterwaysView.swift
//  HealthGuard
//
//  Created by Heather Nichols on 4/28/26.
//

import SwiftUI

struct WaterwaysView: View {
    @StateObject private var viewModel = WaterwayViewModel()
    
    var body: some View {
        NavigationStack {
            VStack {
                // Search Bar
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundStyle(.gray)
                    TextField("Enter state code (e.g. AL)", text: $viewModel.searchState)
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.characters)
                    Button("Search") {
                        Task {
                            await viewModel.fetchWaterways()
                        }
                    }
                    .foregroundStyle(.blue)
                    .fontWeight(.semibold)
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
                .padding(.horizontal)
                
                if viewModel.isLoading {
                    Spacer()
                    ProgressView("Loading waterways...")
                    Spacer()
                } else if let error = viewModel.errorMessage {
                    Spacer()
                    Text(error)
                        .foregroundStyle(.red)
                        .padding()
                    Spacer()
                } else if !viewModel.filteredWaterways.isEmpty {
                    List(viewModel.filteredWaterways) { waterway in
                        NavigationLink(destination: WaterwayDetailView(waterway: waterway)) {
                            WaterwayRowView(waterway: waterway)
                        }
                    }
                } else {
                    Spacer()
                    VStack(spacing: 10) {
                        Image(systemName: "water.waves")
                            .font(.system(size: 50))
                            .foregroundStyle(.blue)
                        Text("Enter a state code to find waterways")
                            .multilineTextAlignment(.center)
                            .foregroundStyle(.secondary)
                        Text("Example: AL, FL, TX, CA")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .padding()
                    Spacer()
                }
            }
            .navigationTitle("🏞️ Waterways")
        }
    }
}

#Preview {
    WaterwaysView()
}
