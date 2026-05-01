//
//  WaterQuality.swift
//  HealthGuard
//
//  Created by Heather Nichols on 4/28/26.
//

import Foundation

struct WaterQualityResponse: Codable {
    let data: WaterQualityData
}

struct WaterQualityData: Codable {
    let zip: String
    let city: String
    let state: String
    let primarySystem: WaterSystem
    let totalViolations: Int
    let healthViolations: Int
    let unresolvedViolations: Int
    let contaminants: [Contaminant]
    let recentViolations: [Violation]
    let leadLevel: Double?
    let leadExceedsActionLevel: Bool
    let radonRisk: String?
    let homeSafetyScore: Int?
    let homeSafetyGrade: String?
    let latitude: Double
    let longitude: Double
}

struct WaterSystem: Codable {
    let name: String
    let source: String
    let sourceLabel: String
}

struct Contaminant: Codable {
    let name: String
    let category: String
    let violationCount: Int
    let healthBased: Bool
}

struct Violation: Codable {
    let contaminant: String
    let date: String
    let resolved: Bool
    let healthBased: Bool
    let system: String
}
