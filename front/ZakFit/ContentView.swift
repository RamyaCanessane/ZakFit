//
//  ContentView.swift
//  ZakFit
//
//  Created by Canessane Ramya on 30/11/2026.
//

import SwiftUI

struct ContentView: View {
    @Environment(SessionManager.self) private var session
    
    var body: some View {
        TabView {
            Tab("Accueil", systemImage: "house.fill") {
                
            }

            Tab("Repas", systemImage: "fork.knife") {
                MealsView()
            }

            Tab("Activités", systemImage: "waveform.path.ecg") {
               ActivitiesView()
            }

            Tab("Profil", systemImage: "person.fill") {
                Button("Se déconnecter") { session.logout() }
            }
        }
        .tint(.mainOrange)
    }
}

#Preview {
    ContentView()
        .environment(SessionManager())
}
