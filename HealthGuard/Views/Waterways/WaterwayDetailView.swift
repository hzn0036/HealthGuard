//
//  WaterwayDetailView.swift
//  HealthGuard
//
//  Created by Heather Nichols on 4/28/26.
//

import SwiftUI
struct WaterwayDetailView: View {
    let waterway: WaterwayUnit
    @State private var safetyData: [UseAttainment] = []
    @State private var isLoadingSafety = false
    @State private var safetyError: String?
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 15) {
                
                // Name and Type
                VStack(alignment: .leading, spacing: 5) {
                    Text(waterway.assessmentUnitName)
                        .font(.headline)
                    if let description = waterway.locationDescriptionText {
                        Text(description)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(.systemGray6))
                .cornerRadius(12)
                
                
                if let waterType = waterway.waterTypes.first {
                    HStack {
                        Text("Water Type:")
                            .fontWeight(.semibold)
                        Spacer()
                        Text(waterType.waterTypeCode.capitalized)
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                    
                    if let size = waterType.waterSizeNumber, let units = waterType.unitsCode {
                        HStack {
                            Text("Size:")
                                .fontWeight(.semibold)
                            Spacer()
                            Text("\(String(format: "%.2f", size)) \(units)")
                        }
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(12)
                    }
                }
                
                // Location Info
                ForEach(waterway.locations, id: \.locationTypeCode) { location in
                    HStack {
                        Text(location.locationTypeCode == "County" ? "County:" :
                                location.locationTypeCode == "River Basin" ? "River Basin:" : location.locationTypeCode)
                        .fontWeight(.semibold)
                        Spacer()
                        Text(location.locationText)
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                }
                
                // Safety Information
                VStack(alignment: .leading, spacing: 8) {
                    Text("⚠️ Safety Information")
                        .font(.headline)
                    
                    if isLoadingSafety {
                        ProgressView("Loading safety data...")
                    } else if let safetyError = safetyError {
                        Text(safetyError)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    } else if safetyData.isEmpty {
                        Text("No safety assessment data was found for this waterway.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    } else {
                        ForEach(safetyData, id: \.useName) { use in
                            HStack(alignment: .top) {
                                Text(use.useName)
                                    .font(.subheadline)
                                    .fontWeight(.semibold)
                                Spacer()
                                Text(use.useAttainmentCodeName)
                                    .font(.subheadline)
                                    .multilineTextAlignment(.trailing)
                                    .foregroundStyle(safetyColor(use.useAttainmentCodeName))
                            }
                        }
                    }
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
            }
            .padding()
        }
        .task {
            await loadSafetyData()
        }
        .navigationTitle("Waterway Details")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    func loadSafetyData() async {
        guard let organizationId = waterway.organizationIdentifier else {
            safetyError = "Missing organization ID for this waterway."
            return
        }
        
        isLoadingSafety = true
        safetyError = nil
        
        do {
            safetyData = try await WaterwayService().fetchAssessment(
                assessmentUnitId: waterway.assessmentUnitIdentifier,
                organizationId: organizationId
            )
        } catch {
            safetyError = "Could not load safety assessment data."
        }
        
        isLoadingSafety = false
    }
    
    func safetyColor(_ status: String) -> Color {
        let lowered = status.lowercased()
        if lowered.contains("not") || lowered.contains("impaired") {
            return .red
        } else if lowered.contains("fully") || lowered.contains("supporting") {
            return .green
        } else {
            return .orange
        }
    }
}
