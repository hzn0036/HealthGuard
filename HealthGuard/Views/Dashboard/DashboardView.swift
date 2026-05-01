//
//  DashboardView.swift
//  HealthGuard
//
//  Created by Heather Nichols on 4/28/26.
//

import SwiftUI
import FirebaseFirestore
import FirebaseAuth

struct DashboardView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @State private var savedZipCodes: [String] = []
    @State private var savedStates: [String] = []
    @State private var alertPreferences: [String] = []
    @State private var newZip = ""
    @State private var newState = ""
    @State private var isLoading = false
    
    var body: some View {
        NavigationStack {
            List {
                // Account Section
                Section("👤 Account") {
                    if let email = authViewModel.user?.email {
                        HStack {
                            Text("Email")
                                .foregroundStyle(.secondary)
                            Spacer()
                            Text(email)
                                .font(.subheadline)
                        }
                    }
                    
                    Button("Sign Out") {
                        authViewModel.signOut()
                    }
                    .foregroundStyle(.red)
                }
                
                // Saved Zip Codes
                Section("📍 Saved Zip Codes") {
                    ForEach(savedZipCodes, id: \.self) { zip in
                        Text(zip)
                    }
                    .onDelete { indexSet in
                        savedZipCodes.remove(atOffsets: indexSet)
                        saveToFirestore()
                    }
                    
                    HStack {
                        TextField("Add zip code", text: $newZip)
                            .keyboardType(.numberPad)
                        Button("Add") {
                            if !newZip.isEmpty && !savedZipCodes.contains(newZip) {
                                savedZipCodes.append(newZip)
                                newZip = ""
                                saveToFirestore()
                            }
                        }
                        .foregroundStyle(.teal)
                        .buttonStyle(.bordered)
                    }
                }
                
                // Saved States
                Section("🗺️ Saved States") {
                    ForEach(savedStates, id: \.self) { state in
                        Text(state)
                    }
                    .onDelete { indexSet in
                        savedStates.remove(atOffsets: indexSet)
                        saveToFirestore()
                    }
                    
                    HStack {
                        TextField("Add state (e.g. AL)", text: $newState)
                            .autocorrectionDisabled()
                            .textInputAutocapitalization(.characters)
                        Button("Add") {
                            if !newState.isEmpty && !savedStates.contains(newState.uppercased()) {
                                savedStates.append(newState.uppercased())
                                newState = ""
                                saveToFirestore()
                            }
                        }
                        .foregroundStyle(.teal)
                        .buttonStyle(.bordered)
                    }
                }
                
                
                Section("🔔 Alert Preferences") {
                    Text("Get notified about:")
                        .foregroundStyle(.secondary)
                        .font(.caption)
                    
                    ForEach(["food", "medication", "products"], id: \.self) { category in
                        HStack {
                            Text(categoryLabel(category))
                            Spacer()
                            if alertPreferences.contains(category) {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundStyle(.teal)
                            } else {
                                Image(systemName: "circle")
                                    .foregroundStyle(.gray)
                            }
                        }
                        .contentShape(Rectangle())
                        .onTapGesture {
                            togglePreference(category)
                        }
                    }
                }
            }
            .navigationTitle("🛡️ Dashboard")
            .task {
                await loadFromFirestore()
            }
        }
    }
    
    func categoryLabel(_ category: String) -> String {
        switch category {
        case "food": return "🍔 Food Recalls"
        case "medication": return "💊 Medication Recalls"
        case "products": return "🧴 Product Recalls"
        default: return category
        }
    }
    
    func togglePreference(_ category: String) {
        if alertPreferences.contains(category) {
            alertPreferences.removeAll { $0 == category }
        } else {
            alertPreferences.append(category)
        }
        saveToFirestore()
    }
    
    func loadFromFirestore() async {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        let db = Firestore.firestore()
        do {
            let doc = try await db.collection("users").document(uid).getDocument()
            if let data = doc.data() {
                savedZipCodes = data["savedZipCodes"] as? [String] ?? []
                savedStates = data["savedStates"] as? [String] ?? []
                alertPreferences = data["alertPreferences"] as? [String] ?? []
            }
        } catch {
            print("Error loading from Firestore: \(error)")
        }
    }
    
    func saveToFirestore() {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        let db = Firestore.firestore()
        db.collection("users").document(uid).setData([
            "savedZipCodes": savedZipCodes,
            "savedStates": savedStates,
            "alertPreferences": alertPreferences
        ], merge: true)
    }
}

#Preview {
    DashboardView()
        .environmentObject(AuthViewModel())
}
