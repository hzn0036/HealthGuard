//
//  WaterwayViewModel.swift
//  HealthGuard
//
//  Created by Heather Nichols on 4/28/26.
//

import Foundation
import Combine

@MainActor
class WaterwayViewModel: ObservableObject {
    @Published var waterways: [WaterwayUnit] = []
    @Published var filteredWaterways: [WaterwayUnit] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var searchState = ""
    
    private let service = WaterwayService()
    
    func fetchWaterways() async {
        guard !searchState.isEmpty else {
            errorMessage = "Please enter a state code (e.g. AL)"
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        do {
            waterways = try await service.fetchWaterways(stateCode: searchState.uppercased())
            filteredWaterways = waterways
        } catch {
            errorMessage = "Could not load waterways. Please try again."
        }
        
        isLoading = false
    }
}
