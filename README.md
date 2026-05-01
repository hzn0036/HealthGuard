# HealthGuard

A mobile iOS application that provides real-time public health and safety information for users across the United States.

## Features
- 💧 **Tap Water Quality** — check contaminants, violations, lead levels, and safety grade by zip code
- 🏞️ **Waterways** — swimming and fishing safety assessments for lakes and rivers by state
- 🔴 **Recalls** — active food, medication, and consumer product recalls from the last 30 days
- 🌿 **Environment** — real-time air quality, pollen levels, and pollution data by zip code
- 🛡️ **Dashboard** — save locations, set alert preferences, and manage your account (requires login)

## APIs Used
- ZipCheckup API — tap water quality data
- EPA ATTAINS API — waterway swimming and fishing safety assessments
- FDA API — food and drug recall data
- CPSC API — consumer product recall data
- AirNow API — real-time air quality index
- Open-Meteo API — pollen and air quality forecast data

## Technologies
- SwiftUI
- MVVM Architecture
- Firebase Authentication
- Firebase Firestore
- Swift Package Manager

## Setup
1. Clone the repository
2. Add your GoogleService-Info.plist from Firebase to the project
3. Add your AirNow API key to EnvironmentService.swift
4. Build and run in Xcode

## Course
CPSC5340 — Mobile Applications Development
Auburn University
