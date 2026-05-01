//
//  WaterwayRowView.swift
//  HealthGuard
//
//  Created by Heather Nichols on 4/28/26.
//

import SwiftUI

struct WaterwayRowView: View {
    let waterway: WaterwayUnit
    
    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(waterway.assessmentUnitName)
                .font(.subheadline)
                .fontWeight(.semibold)
            if let description = waterway.locationDescriptionText {
                Text(description)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
            }
            HStack {
                if let waterType = waterway.waterTypes.first {
                    Label(waterType.waterTypeCode.capitalized, systemImage: waterTypeIcon(waterType.waterTypeCode))
                        .font(.caption)
                        .foregroundStyle(.blue)
                }
                Spacer()
                if let county = waterway.locations.first(where: { $0.locationTypeCode == "County" }) {
                    Text(county.locationText)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .padding(.vertical, 4)
    }
    
    func waterTypeIcon(_ type: String) -> String {
        switch type.uppercased() {
        case "LAKE", "RESERVOIR": return "drop.fill"
        case "STREAM", "RIVER": return "water.waves"
        case "WETLAND": return "leaf.fill"
        default: return "drop.fill"
        }
    }
}
