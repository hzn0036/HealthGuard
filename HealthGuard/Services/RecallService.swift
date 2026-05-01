//
//  RecallService.swift
//  HealthGuard
//
//  Created by Heather Nichols on 4/28/26.
//
//

import Foundation

class RecallService {
    
    // Get date 30 days ago formatted for FDA API
    private func thirtyDaysAgo() -> String {
        let date = Calendar.current.date(byAdding: .day, value: -30, to: Date())!
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyyMMdd"
        return formatter.string(from: date)
    }
    
    // Get date 30 days ago formatted for CPSC API
    private func thirtyDaysAgoCPSC() -> String {
        let date = Calendar.current.date(byAdding: .day, value: -30, to: Date())!
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.string(from: date)
    }
    
    // Fetch Food Recalls
    func fetchFoodRecalls() async throws -> [FDARecall] {
        let dateStr = thirtyDaysAgo()
        let urlString = "https://api.fda.gov/food/enforcement.json?search=status:\"Ongoing\"+AND+recall_initiation_date:[\(dateStr)+TO+99991231]&limit=50"
        guard let url = URL(string: urlString) else { throw URLError(.badURL) }
        let (data, _) = try await URLSession.shared.data(from: url)
        let response = try JSONDecoder().decode(FDARecallResponse.self, from: data)
        return response.results
    }
    
    // Fetch Drug Recalls
    func fetchDrugRecalls() async throws -> [FDARecall] {
        let dateStr = thirtyDaysAgo()
        let urlString = "https://api.fda.gov/drug/enforcement.json?search=status:\"Ongoing\"+AND+recall_initiation_date:[\(dateStr)+TO+99991231]&limit=50"
        guard let url = URL(string: urlString) else { throw URLError(.badURL) }
        let (data, _) = try await URLSession.shared.data(from: url)
        let response = try JSONDecoder().decode(FDARecallResponse.self, from: data)
        return response.results
    }
    
    // Fetch Product Recalls
    func fetchProductRecalls() async throws -> [CPSCRecall] {
        let dateStr = thirtyDaysAgoCPSC()
        let urlString = "https://www.saferproducts.gov/RestWebServices/Recall?format=json&RecallDateStart=\(dateStr)"
        guard let url = URL(string: urlString) else { throw URLError(.badURL) }
        let (data, _) = try await URLSession.shared.data(from: url)
        let recalls = try JSONDecoder().decode([CPSCRecall].self, from: data)
        return recalls
    }
}
