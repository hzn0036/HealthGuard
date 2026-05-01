//
//  AuthViewModel.swift
//  HealthGuard
//
//  Created by Heather Nichols on 4/28/26.
//


import Foundation
import FirebaseAuth
import FirebaseFirestore
import Combine

@MainActor
class AuthViewModel: ObservableObject {
    @Published var user: User?
    @Published var isLoggedIn = false
    @Published var isGuest = false
    @Published var errorMessage = ""
    @Published var isLoading = false
    
    private var authStateHandler: AuthStateDidChangeListenerHandle?
    
    init() {
        authStateHandler = Auth.auth().addStateDidChangeListener { [weak self] _, user in
            Task { @MainActor in
                self?.user = user
                self?.isLoggedIn = user != nil
            }
        }
    }
    
    func login(email: String, password: String) async {
        isLoading = true
        errorMessage = ""
        do {
            try await Auth.auth().signIn(withEmail: email, password: password)
            isGuest = false
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }
    
    func signup(email: String, password: String) async {
        isLoading = true
        errorMessage = ""
        do {
            let result = try await Auth.auth().createUser(withEmail: email, password: password)
            // Create user document in Firestore
            let db = Firestore.firestore()
            try await db.collection("users").document(result.user.uid).setData([
                "email": email,
                "createdAt": Date(),
                "savedZipCodes": [],
                "savedStates": [],
                "alertPreferences": []
            ])
            isGuest = false
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }
    
    func signOut() {
        try? Auth.auth().signOut()
        isGuest = false
    }
    
    func continueAsGuest() {
        isGuest = true
    }
}
