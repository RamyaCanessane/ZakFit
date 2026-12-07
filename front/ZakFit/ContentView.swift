//
//  ContentView.swift
//  ZakFit
//
//  Created by Canessane Ramya on 30/11/2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            Tab("Accueil", systemImage: "house.fill") {
                
            }

            Tab("Repas", systemImage: "fork.knife") {
                
            }

            Tab("Activités", systemImage: "waveform.path.ecg") {
               
            }

            Tab("Profil", systemImage: "person.fill") {
                
            }
        }
        .tint(.mainOrange)
    }
}

#Preview {
    ContentView()
}
