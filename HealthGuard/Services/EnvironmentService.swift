//
//  EnvironmentService.swift
//  HealthGuard
//
//  Created by Heather Nichols on 4/28/26.
//

import Foundation
class EnvironmentService {
    
    private let airNowAPIKey = "166B5D06-76FC-4CF7-B4FE-E35E0D586A3D"
    
    // Fetch Air Quality from AirNow by zip code
    func fetchAirQuality(zip: String) async throws -> [AirQualityObservation] {
        let urlString = "https://www.airnowapi.org/aq/observation/zipCode/current/?format=application/json&zipCode=\(zip)&distance=150&API_KEY=\(airNowAPIKey)"
        guard let url = URL(string: urlString) else { throw URLError(.badURL) }
        print("AirNow URL: \(urlString)")
        let (data, _) = try await URLSession.shared.data(from: url)
        print("AirNow Response: \(String(data: data, encoding: .utf8) ?? "no data")")
        let observations = try JSONDecoder().decode([AirQualityObservation].self, from: data)
        return observations
    }
    
    // Fetch Pollen and AQI from Open-Meteo by lat/lon
    func fetchPollenData(lat: Double, lon: Double) async throws -> PollenResponse {
        let urlString = "https://air-quality-api.open-meteo.com/v1/air-quality?latitude=\(lat)&longitude=\(lon)&hourly=alder_pollen,birch_pollen,grass_pollen,ragweed_pollen,us_aqi&forecast_days=1"
        guard let url = URL(string: urlString) else { throw URLError(.badURL) }
        let (data, _) = try await URLSession.shared.data(from: url)
        let response = try JSONDecoder().decode(PollenResponse.self, from: data)
        return response
    }
    
    
}
