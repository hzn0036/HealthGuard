//
//  EnvironmentViewModel.swift
//  HealthGuard
//
//  Created by Heather Nichols on 4/28/26.
//

import Foundation
import Combine

@MainActor
class EnvironmentViewModel: ObservableObject {
    @Published var airQuality: [AirQualityObservation] = []
    @Published var pollenData: PollenResponse?
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var searchZip = ""
    
    private let service = EnvironmentService()
    
    func fetchEnvironmentData(lat: Double, lon: Double, zip: String) async {
        isLoading = true
        errorMessage = nil
        
        do {
            async let air = service.fetchAirQuality(zip: zip)
            async let pollen = service.fetchPollenData(lat: lat, lon: lon)
            
            airQuality = try await air
            pollenData = try await pollen
        } catch {
            errorMessage = "Could not load environment data. Please try again."
        }
        
        isLoading = false
    }
}

