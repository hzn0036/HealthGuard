//
//  Waterway.swift
//  HealthGuard
//
//  Created by Heather Nichols on 4/28/26.
//

import Foundation

struct WaterwayResponse: Codable {
    let items: [WaterwayOrganization]
}

struct WaterwayOrganization: Codable {
    let organizationIdentifier: String
    let organizationName: String
    let assessmentUnits: [WaterwayUnit]
}


struct WaterType: Codable {
    let waterTypeCode: String
    let waterSizeNumber: Double?
    let unitsCode: String?
}

struct WaterwayLocation: Codable {
    let locationTypeCode: String
    let locationText: String
}

// Assessment data for swimming/fishing safety
struct AssessmentResponse: Codable {
    let items: [AssessmentOrganization]
}

struct AssessmentOrganization: Codable {
    let assessments: [Assessment]
}

struct Assessment: Codable {
    let assessmentUnitIdentifier: String
    let useAttainments: [UseAttainment]
}

struct UseAttainment: Codable {
    let useName: String
    let useAttainmentCodeName: String
}
struct WaterwayUnit: Codable, Identifiable {
    var id: String { assessmentUnitIdentifier }
    let assessmentUnitIdentifier: String
    let assessmentUnitName: String
    let locationDescriptionText: String?
    let stateCode: String
    let waterTypes: [WaterType]
    let locations: [WaterwayLocation]
    let organizationIdentifier: String?
}
