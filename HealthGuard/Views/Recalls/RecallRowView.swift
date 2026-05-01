//
//  RecallRowView.swift
//  HealthGuard
//
//  Created by Heather Nichols on 4/28/26.
//

import SwiftUI

// Recall Row View
struct RecallRowView: View {
    let title: String
    let reason: String
    let classification: String
    let date: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(title)
                .font(.subheadline)
                .fontWeight(.semibold)
                .lineLimit(2)
            Text(reason)
                .font(.caption)
                .foregroundStyle(.secondary)
                .lineLimit(2)
            HStack {
                if !classification.isEmpty {
                    Text(classification)
                        .font(.caption2)
                        .fontWeight(.semibold)
                        .foregroundStyle(classificationColor(classification))
                }
                Spacer()
                Text(formatDate(date))
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
    
    func classificationColor(_ classification: String) -> Color {
        switch classification {
        case "Class I": return .red
        case "Class II": return .orange
        case "Class III": return .green
        default: return .gray
        }
    }
    
    func formatDate(_ dateStr: String) -> String {
        if dateStr.count == 8 {
            let year = dateStr.prefix(4)
            let month = dateStr.dropFirst(4).prefix(2)
            let day = dateStr.dropFirst(6).prefix(2)
            return "\(month)/\(day)/\(year)"
        }
        return dateStr
    }
}
