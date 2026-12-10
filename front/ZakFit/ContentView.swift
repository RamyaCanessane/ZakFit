//
//  ContentView.swift
//  ZakFit
//
//  Created by Canessane Ramya on 30/11/2026.
//

import SwiftUI

enum AppTab: Hashable {
    case home, meals, activities, profile
}

struct ContentView: View {
    @Environment(SessionManager.self) private var session
    @State private var selection: AppTab = .home

    var body: some View {
        TabView(selection: $selection) {
            Tab("Accueil", systemImage: "house.fill", value: AppTab.home) {
                DashboardView { selection = .activities }
            }
            Tab("Repas", systemImage: "fork.knife", value: AppTab.meals) {
                MealsView()
            }
            Tab("Activités", systemImage: "waveform.path.ecg", value: AppTab.activities) {
                ActivitiesView()
            }
            Tab("Profil", systemImage: "person.fill", value: AppTab.profile) {
                Button("Se déconnecter") { session.logout() } // provisoire
            }
        }
        .tint(.mainOrange)
    }
}

#Preview {
    ContentView()
        .environment(SessionManager())
}
