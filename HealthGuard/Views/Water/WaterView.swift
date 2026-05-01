//
//  WaterView.swift
//  HealthGuard
//
//  Created by Heather Nichols on 4/28/26.
//

import SwiftUI

struct WaterView: View {
    @StateObject private var viewModel = WaterViewModel()
    
    var body: some View {
        NavigationStack {
            VStack {
                // Search
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundStyle(.gray)
                    TextField("Enter zip code", text: $viewModel.searchZip)
                        .keyboardType(.numberPad)
                    Button("Search") {
                        Task {
                            await viewModel.fetchWaterQuality()
                        }
                    }
                    .foregroundStyle(.teal)
                    .fontWeight(.semibold)
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
                .padding(.horizontal)
                
                if viewModel.isLoading {
                    Spacer()
                    ProgressView("Fetching water data...")
                    Spacer()
                } else if let error = viewModel.errorMessage {
                    Spacer()
                    Text(error)
                        .foregroundStyle(.red)
                    Spacer()
                } else if let data = viewModel.waterData {
                    ScrollView {
                        VStack(spacing: 15) {
                            
                            // Grade Card
                            VStack(spacing: 8) {
                                Text(data.primarySystem.name)
                                    .font(.headline)
                                    .multilineTextAlignment(.center)
                                Text(data.primarySystem.sourceLabel)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                                if let grade = data.homeSafetyGrade {
                                    Text(grade)
                                        .font(.system(size: 60, weight: .bold))
                                        .foregroundStyle(gradeColor(grade))
                                }
                                if let score = data.homeSafetyScore {
                                    Text("Safety Score: \(score)/100")
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                }
                            }
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(12)
                            .padding(.horizontal)
                            
                            //  Summary
                            HStack(spacing: 15) {
                                VStack {
                                    Text("\(data.totalViolations)")
                                        .font(.title)
                                        .fontWeight(.bold)
                                        .foregroundStyle(.orange)
                                    Text("Total\nViolations")
                                        .font(.caption)
                                        .multilineTextAlignment(.center)
                                }
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color(.systemGray6))
                                .cornerRadius(12)
                                
                                VStack {
                                    Text("\(data.healthViolations)")
                                        .font(.title)
                                        .fontWeight(.bold)
                                        .foregroundStyle(.red)
                                    Text("Health\nViolations")
                                        .font(.caption)
                                        .multilineTextAlignment(.center)
                                }
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color(.systemGray6))
                                .cornerRadius(12)
                                
                                VStack {
                                    Text("\(data.unresolvedViolations)")
                                        .font(.title)
                                        .fontWeight(.bold)
                                        .foregroundStyle(.purple)
                                    Text("Unresolved\nViolations")
                                        .font(.caption)
                                        .multilineTextAlignment(.center)
                                }
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color(.systemGray6))
                                .cornerRadius(12)
                            }
                            .padding(.horizontal)
                            
                            // Lead
                            if let lead = data.leadLevel {
                                HStack {
                                    Image(systemName: data.leadExceedsActionLevel ? "exclamationmark.triangle.fill" : "checkmark.circle.fill")
                                        .foregroundStyle(data.leadExceedsActionLevel ? .red : .green)
                                    Text("Lead Level: \(String(format: "%.3f", lead)) mg/L")
                                    Spacer()
                                    Text(data.leadExceedsActionLevel ? "⚠️ Exceeds Limit" : "✅ Safe")
                                        .font(.caption)
                                }
                                .padding()
                                .background(Color(.systemGray6))
                                .cornerRadius(12)
                                .padding(.horizontal)
                            }
                            
                            // Contaminants
                            if !data.contaminants.isEmpty {
                                VStack(alignment: .leading, spacing: 10) {
                                    Text("Contaminants Found")
                                        .font(.headline)
                                        .padding(.horizontal)
                                    
                                    ForEach(data.contaminants, id: \.name) { contaminant in
                                        HStack {
                                            VStack(alignment: .leading) {
                                                Text(contaminant.name)
                                                    .fontWeight(.semibold)
                                                Text(contaminant.category)
                                                    .font(.caption)
                                                    .foregroundStyle(.secondary)
                                            }
                                            Spacer()
                                            Text("\(contaminant.violationCount) violations")
                                                .font(.caption)
                                                .foregroundStyle(contaminant.healthBased ? .red : .orange)
                                        }
                                        .padding()
                                        .background(Color(.systemGray6))
                                        .cornerRadius(12)
                                        .padding(.horizontal)
                                    }
                                }
                            }
                            
                            // Radon 
                            if let radon = data.radonRisk {
                                HStack {
                                    Text("Radon Risk:")
                                        .fontWeight(.semibold)
                                    Spacer()
                                    Text(radon)
                                        .foregroundStyle(radon == "Low" ? .green : radon == "Moderate" ? .orange : .red)
                                }
                                .padding()
                                .background(Color(.systemGray6))
                                .cornerRadius(12)
                                .padding(.horizontal)
                            }
                        }
                        .padding(.vertical)
                    }
                } else {
                    Spacer()
                    VStack(spacing: 10) {
                        Image(systemName: "drop.fill")
                            .font(.system(size: 50))
                            .foregroundStyle(.teal)
                        Text("Enter a zip code to check your water quality")
                            .multilineTextAlignment(.center)
                            .foregroundStyle(.secondary)
                    }
                    .padding()
                    Spacer()
                }
            }
            .navigationTitle("💧 Tap Water")
        }
    }
    
    func gradeColor(_ grade: String) -> Color {
        switch grade {
        case "A": return .green
        case "B": return .blue
        case "C": return .orange
        case "D": return .red
        default: return .gray
        }
    }
}

#Preview {
    WaterView()
}
