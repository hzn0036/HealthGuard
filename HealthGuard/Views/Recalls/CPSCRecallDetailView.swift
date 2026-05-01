//
//  CPSCRecallDetailView.swift
//  HealthGuard
//
//  Created by Heather Nichols on 4/28/26.
//

import SwiftUI

// CPSC Recall Detail View
struct CPSCRecallDetailView: View {
    let recall: CPSCRecall
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 15) {
                
                Text(recall.title)
                    .font(.headline)
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                
                InfoCard(title: "Description", content: recall.description)
                
                if let hazard = recall.hazards.first {
                    InfoCard(title: "Hazard", content: hazard.name)
                }
                
                if let remedy = recall.remedies.first {
                    InfoCard(title: "What To Do", content: remedy.name)
                }
                
                if let injury = recall.injuries.first {
                    InfoCard(title: "Injuries Reported", content: injury.name)
                }
                
                if let contact = recall.consumerContact {
                    InfoCard(title: "Contact", content: contact)
                }
            }
            .padding()
        }
        .navigationTitle("Product Recall")
        .navigationBarTitleDisplayMode(.inline)
    }
}
