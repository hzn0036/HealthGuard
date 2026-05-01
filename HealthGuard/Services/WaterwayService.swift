//
//  WaterwayService.swift
//  HealthGuard
//
//  Created by Heather Nichols on 4/28/26.
//

import Foundation

class WaterwayService {
    
    func fetchWaterways(stateCode: String) async throws -> [WaterwayUnit] {
        let urlString = "https://attains.epa.gov/attains-public/api/assessmentUnits?stateCode=\(stateCode)&limit=30"
        guard let url = URL(string: urlString) else { throw URLError(.badURL) }
        let (data, _) = try await URLSession.shared.data(from: url)
        let response = try JSONDecoder().decode(WaterwayResponse.self, from: data)
        
        var units: [WaterwayUnit] = []
        for org in response.items {
            for unit in org.assessmentUnits {
                let unitWithOrg = WaterwayUnit(
                    assessmentUnitIdentifier: unit.assessmentUnitIdentifier,
                    assessmentUnitName: unit.assessmentUnitName,
                    locationDescriptionText: unit.locationDescriptionText,
                    stateCode: unit.stateCode,
                    waterTypes: unit.waterTypes,
                    locations: unit.locations,
                    organizationIdentifier: org.organizationIdentifier
                )
                units.append(unitWithOrg)
            }
        }
        return units
    }
    
    func fetchAssessment(assessmentUnitId: String, organizationId: String) async throws -> [UseAttainment] {
        let urlString = "https://attains.epa.gov/attains-public/api/assessments?assessmentUnitIdentifier=\(assessmentUnitId)&organizationId=\(organizationId)"
        guard let url = URL(string: urlString) else { throw URLError(.badURL) }
        let (data, _) = try await URLSession.shared.data(from: url)
        let response = try JSONDecoder().decode(AssessmentResponse.self, from: data)
        return response.items.first?.assessments.first?.useAttainments ?? []
    }
}
