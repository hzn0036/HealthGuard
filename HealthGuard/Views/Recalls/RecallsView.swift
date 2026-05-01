//
//  RecallsView.swift
//  HealthGuard
//
//  Created by Heather Nichols on 4/28/26.
//

import SwiftUI


struct RecallsView: View {
    @StateObject private var viewModel = RecallViewModel()
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                
                // Category Filter Bar
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 10) {
                        FilterButton(title: "All", isSelected: viewModel.selectedCategory == .all) {
                            viewModel.selectedCategory = .all
                        }
                        FilterButton(title: "🍔 Food", isSelected: viewModel.selectedCategory == .food) {
                            viewModel.selectedCategory = .food
                        }
                        FilterButton(title: "💊 Medication", isSelected: viewModel.selectedCategory == .medication) {
                            viewModel.selectedCategory = .medication
                        }
                        FilterButton(title: "🧴 Products", isSelected: viewModel.selectedCategory == .products) {
                            viewModel.selectedCategory = .products
                        }
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 10)
                }
                
                if viewModel.isLoading {
                    Spacer()
                    ProgressView("Loading recalls...")
                    Spacer()
                } else if let error = viewModel.errorMessage {
                    Spacer()
                    Text(error)
                        .foregroundStyle(.red)
                        .padding()
                    Spacer()
                } else {
                    List {
                        // Food Recalls
                        if !viewModel.filteredFoodRecalls.isEmpty {
                            Section("🍔 Food Recalls (\(viewModel.filteredFoodRecalls.count))") {
                                ForEach(viewModel.filteredFoodRecalls) { recall in
                                    NavigationLink(destination: FDARecallDetailView(recall: recall, category: "Food")) {
                                        RecallRowView(
                                            title: recall.productDescription,
                                            reason: recall.reasonForRecall,
                                            classification: recall.classification,
                                            date: recall.recallInitiationDate
                                        )
                                    }
                                }
                            }
                        }
                        
                        // Drug Recalls
                        if !viewModel.filteredDrugRecalls.isEmpty {
                            Section("💊 Medication Recalls (\(viewModel.filteredDrugRecalls.count))") {
                                ForEach(viewModel.filteredDrugRecalls) { recall in
                                    NavigationLink(destination: FDARecallDetailView(recall: recall, category: "Medication")) {
                                        RecallRowView(
                                            title: recall.productDescription,
                                            reason: recall.reasonForRecall,
                                            classification: recall.classification,
                                            date: recall.recallInitiationDate
                                        )
                                    }
                                }
                            }
                        }
                        
                        // Product Recalls
                        if !viewModel.filteredProductRecalls.isEmpty {
                            Section("🧴 Product Recalls (\(viewModel.filteredProductRecalls.count))") {
                                ForEach(viewModel.filteredProductRecalls) { recall in
                                    NavigationLink(destination: CPSCRecallDetailView(recall: recall)) {
                                        RecallRowView(
                                            title: recall.title,
                                            reason: recall.hazards.first?.name ?? "See details",
                                            classification: "",
                                            date: recall.recallDate
                                        )
                                    }
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("🔴 Recalls")
            .task {
                await viewModel.fetchAllRecalls()
            }
        }
    }
}



#Preview {
    RecallsView()
}
