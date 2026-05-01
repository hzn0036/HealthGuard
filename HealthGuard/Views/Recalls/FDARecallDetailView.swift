//
//  FDARecallDetailView.swift
//  HealthGuard
//
//  Created by Heather Nichols on 4/28/26.
//

import SwiftUI

//FDA Recall Detail View
struct FDARecallDetailView: View {
    let recall: FDARecall
    let category: String
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 15) {
                
                Text(recall.productDescription)
                    .font(.headline)
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                
                InfoCard(title: "Reason for Recall", content: recall.reasonForRecall)
                InfoCard(title: "Classification", content: recall.classification)
                InfoCard(title: "Recalling Firm", content: recall.recallingFirm)
                InfoCard(title: "Distribution", content: recall.distributionPattern)
                InfoCard(title: "Status", content: recall.status)
            }
            .padding()
        }
        .navigationTitle("\(category) Recall")
        .navigationBarTitleDisplayMode(.inline)
    }
}
