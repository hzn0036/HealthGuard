//
//  Recall.swift
//  HealthGuard
//
//  Created by Heather Nichols on 4/28/26.
//

import Foundation

// FDA Food and Drug Recalls
struct FDARecallResponse: Codable {
    let results: [FDARecall]
}

struct FDARecall: Codable, Identifiable {
    var id: String { recallNumber }
    let recallNumber: String
    let status: String
    let recallingFirm: String
    let productDescription: String
    let reasonForRecall: String
    let classification: String
    let distributionPattern: String
    let recallInitiationDate: String
    let productType: String
    
    enum CodingKeys: String, CodingKey {
        case recallNumber = "recall_number"
        case status
        case recallingFirm = "recalling_firm"
        case productDescription = "product_description"
        case reasonForRecall = "reason_for_recall"
        case classification
        case distributionPattern = "distribution_pattern"
        case recallInitiationDate = "recall_initiation_date"
        case productType = "product_type"
    }
}

// CPSC Product Recalls
struct CPSCRecall: Codable, Identifiable {
    let recallID: Int
    let recallNumber: String
    let recallDate: String
    let title: String
    let description: String
    let url: String
    let consumerContact: String?
    let products: [CPSCProduct]
    let hazards: [CPSCHazard]
    let remedies: [CPSCRemedy]
    let injuries: [CPSCInjury]
    
    var id: Int { recallID }
    
    enum CodingKeys: String, CodingKey {
        case recallID = "RecallID"
        case recallNumber = "RecallNumber"
        case recallDate = "RecallDate"
        case title = "Title"
        case description = "Description"
        case url = "URL"
        case consumerContact = "ConsumerContact"
        case products = "Products"
        case hazards = "Hazards"
        case remedies = "Remedies"
        case injuries = "Injuries"
    }
}

struct CPSCProduct: Codable {
    let name: String
    let numberOfUnits: String
    
    enum CodingKeys: String, CodingKey {
        case name = "Name"
        case numberOfUnits = "NumberOfUnits"
    }
}

struct CPSCHazard: Codable {
    let name: String
    
    enum CodingKeys: String, CodingKey {
        case name = "Name"
    }
}

struct CPSCRemedy: Codable {
    let name: String
    
    enum CodingKeys: String, CodingKey {
        case name = "Name"
    }
}

struct CPSCInjury: Codable {
    let name: String
    
    enum CodingKeys: String, CodingKey {
        case name = "Name"
    }
}
