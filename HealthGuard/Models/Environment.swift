//
//  Environment.swift
//  HealthGuard
//
//  Created by Heather Nichols on 4/28/26.
//

import Foundation

// AirNow Air Quality
struct AirQualityObservation: Codable, Identifiable {
    var id: String { parameterName + dateObserved }
    let dateObserved: String
    let hourObserved: Int
    let localTimeZone: String
    let reportingArea: String
    let stateCode: String
    let latitude: Double
    let longitude: Double
    let parameterName: String
    let aqi: Int
    let category: AQICategory
    
    enum CodingKeys: String, CodingKey {
        case dateObserved = "DateObserved"
        case hourObserved = "HourObserved"
        case localTimeZone = "LocalTimeZone"
        case reportingArea = "ReportingArea"
        case stateCode = "StateCode"
        case latitude = "Latitude"
        case longitude = "Longitude"
        case parameterName = "ParameterName"
        case aqi = "AQI"
        case category = "Category"
    }
}

struct AQICategory: Codable {
    let number: Int
    let name: String
    
    enum CodingKeys: String, CodingKey {
        case number = "Number"
        case name = "Name"
    }
}

// Open-Meteo Pollen
struct PollenResponse: Codable {
    let hourly: PollenHourly
    let hourlyUnits: PollenUnits
    
    enum CodingKeys: String, CodingKey {
        case hourly
        case hourlyUnits = "hourly_units"
    }
}

struct PollenHourly: Codable {
    let time: [String]
    let alderPollen: [Double?]
    let birchPollen: [Double?]
    let grassPollen: [Double?]
    let ragweedPollen: [Double?]
    let usAqi: [Int?]
    
    enum CodingKeys: String, CodingKey {
        case time
        case alderPollen = "alder_pollen"
        case birchPollen = "birch_pollen"
        case grassPollen = "grass_pollen"
        case ragweedPollen = "ragweed_pollen"
        case usAqi = "us_aqi"
    }
}

struct PollenUnits: Codable {
    let alderPollen: String
    let grassPollen: String
    
    enum CodingKeys: String, CodingKey {
        case alderPollen = "alder_pollen"
        case grassPollen = "grass_pollen"
    }
}
