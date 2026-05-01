//
//  WaterViewModel.swift
//  HealthGuard
//
//  Created by Heather Nichols on 4/28/26.
//

import Foundation
import Combine

@MainActor
class WaterViewModel: ObservableObject {
    @Published var waterData: WaterQualityData?
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var searchZip = ""
    
    private let service = WaterService()
    
    func fetchWaterQuality() async {
        guard !searchZip.isEmpty else {
            errorMessage = "Please enter a zip code"
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        do {
            waterData = try await service.fetchWaterQuality(zip: searchZip)
        } catch {
            errorMessage = "Could not find water data for this zip code"
        }
        
        isLoading = false
    }
}
