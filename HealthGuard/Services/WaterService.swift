//
//  WaterService.swift
//  HealthGuard
//
//  Created by Heather Nichols on 4/28/26.
//

import Foundation

class WaterService {
    func fetchWaterQuality(zip: String) async throws -> WaterQualityData {
        let urlString = "https://api.zipcheckup.com/v1/zip/\(zip)"
        
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        let response = try JSONDecoder().decode(WaterQualityResponse.self, from: data)
        return response.data
    }
}
