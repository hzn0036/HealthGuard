//
//  RecallViewModel.swift
//  HealthGuard
//
//  Created by Heather Nichols on 4/28/26.
//

import Foundation
import Combine

enum RecallCategory {
    case all, food, medication, products
}

@MainActor
class RecallViewModel: ObservableObject {
    @Published var foodRecalls: [FDARecall] = []
    @Published var drugRecalls: [FDARecall] = []
    @Published var productRecalls: [CPSCRecall] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var selectedCategory: RecallCategory = .all
    
    private let service = RecallService()
    
    func fetchAllRecalls() async {
        isLoading = true
        errorMessage = nil
        
        do {
            async let food = service.fetchFoodRecalls()
            async let drugs = service.fetchDrugRecalls()
            async let products = service.fetchProductRecalls()
            
            foodRecalls = try await food
            drugRecalls = try await drugs
            productRecalls = try await products
        } catch {
            errorMessage = "Could not load recalls. Please try again."
        }
        
        isLoading = false
    }
    
    var filteredFoodRecalls: [FDARecall] {
        selectedCategory == .all || selectedCategory == .food ? foodRecalls : []
    }
    
    var filteredDrugRecalls: [FDARecall] {
        selectedCategory == .all || selectedCategory == .medication ? drugRecalls : []
    }
    
    var filteredProductRecalls: [CPSCRecall] {
        selectedCategory == .all || selectedCategory == .products ? productRecalls : []
    }
    
    var totalCount: Int {
        filteredFoodRecalls.count + filteredDrugRecalls.count + filteredProductRecalls.count
    }
}
