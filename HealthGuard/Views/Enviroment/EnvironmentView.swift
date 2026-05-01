//
//  EnvironmentView.swift
//  HealthGuard
//
//  Created by Heather Nichols on 4/28/26.
//

import SwiftUI

struct EnvironmentView: View {
    @StateObject private var viewModel = EnvironmentViewModel()
    @State private var zipCode = ""
    
    var body: some View {
        NavigationStack {
            VStack {
                
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundStyle(.gray)
                    TextField("Enter zip code", text: $zipCode)
                        .keyboardType(.numberPad)
                    Button("Search") {
                        Task {
                            await searchEnvironment()
                        }
                    }
                    .foregroundStyle(.green)
                    .fontWeight(.semibold)
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
                .padding(.horizontal)
                
                if viewModel.isLoading {
                    Spacer()
                    ProgressView("Loading environment data...")
                    Spacer()
                } else if let error = viewModel.errorMessage {
                    Spacer()
                    Text(error)
                        .foregroundStyle(.red)
                        .padding()
                    Spacer()
                } else if !viewModel.airQuality.isEmpty {
                    ScrollView {
                        VStack(spacing: 15) {
                            
                            
                            VStack(alignment: .leading, spacing: 10) {
                                Text("🌬️ Air Quality")
                                    .font(.headline)
                                    .padding(.horizontal)
                                
                                ForEach(viewModel.airQuality) { observation in
                                    HStack {
                                        VStack(alignment: .leading) {
                                            Text(observation.parameterName)
                                                .fontWeight(.semibold)
                                            Text(observation.reportingArea)
                                                .font(.caption)
                                                .foregroundStyle(.secondary)
                                        }
                                        Spacer()
                                        VStack(alignment: .trailing) {
                                            Text("AQI: \(observation.aqi)")
                                                .fontWeight(.bold)
                                                .foregroundStyle(aqiColor(observation.aqi))
                                            Text(observation.category.name)
                                                .font(.caption)
                                                .foregroundStyle(aqiColor(observation.aqi))
                                        }
                                    }
                                    .padding()
                                    .background(Color(.systemGray6))
                                    .cornerRadius(12)
                                    .padding(.horizontal)
                                }
                            }
                            
                            
                            if let pollen = viewModel.pollenData {
                                VStack(alignment: .leading, spacing: 10) {
                                    Text("🌿 Pollen Levels")
                                        .font(.headline)
                                        .padding(.horizontal)
                                    
                                    let currentHour = Calendar.current.component(.hour, from: Date())
                                    
                                    PollenRow(name: "Grass Pollen", value: pollen.hourly.grassPollen[currentHour])
                                    PollenRow(name: "Ragweed Pollen", value: pollen.hourly.ragweedPollen[currentHour])
                                    PollenRow(name: "Alder Pollen", value: pollen.hourly.alderPollen[currentHour])
                                    PollenRow(name: "Birch Pollen", value: pollen.hourly.birchPollen[currentHour])
                                }
                            }
                        }
                        .padding(.vertical)
                    }
                } else {
                    Spacer()
                    VStack(spacing: 10) {
                        Image(systemName: "leaf.fill")
                            .font(.system(size: 50))
                            .foregroundStyle(.green)
                        Text("Enter a zip code to check air quality and pollen levels")
                            .multilineTextAlignment(.center)
                            .foregroundStyle(.secondary)
                    }
                    .padding()
                    Spacer()
                }
            }
            .navigationTitle("🌿 Environment")
        }
    }
    
    func searchEnvironment() async {
        guard !zipCode.isEmpty else { return }
        let service = WaterService()
        do {
            let waterData = try await service.fetchWaterQuality(zip: zipCode)
            await viewModel.fetchEnvironmentData(
                lat: waterData.latitude,
                lon: waterData.longitude,
                zip: zipCode
            )
        } catch {
            await viewModel.fetchEnvironmentData(lat: 33.52, lon: -86.80, zip: zipCode)
        }
    }
    
    func aqiColor(_ aqi: Int) -> Color {
        switch aqi {
        case 0...50: return .green
        case 51...100: return .yellow
        case 101...150: return .orange
        case 151...200: return .red
        default: return .purple
        }
    }
}

struct PollenRow: View {
    let name: String
    let value: Double?
    
    var body: some View {
        HStack {
            Text(name)
                .fontWeight(.semibold)
            Spacer()
            if let val = value {
                Text("\(String(format: "%.1f", val)) grains/m³")
                    .font(.subheadline)
                    .foregroundStyle(pollenColor(val))
            } else {
                Text("No data")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
        .padding(.horizontal)
    }
    
    func pollenColor(_ value: Double) -> Color {
        switch value {
        case 0...10: return .green
        case 11...50: return .yellow
        case 51...200: return .orange
        default: return .red
        }
    }
}

#Preview {
    EnvironmentView()
}
