//
//  ZakFitApp.swift
//  ZakFit
//
//  Created by Canessane Ramya on 30/11/2026.
//

import SwiftUI

@main
struct ZakFitApp: App {
    @State private var session = SessionManager()

    var body: some Scene {
        WindowGroup {
            Group {
                if session.isAuthenticated {
                    VStack(spacing: 16) {
                        Text("Connecté")
                        Button("Se déconnecter") { session.logout() }
                    }
                } else {
                    MainView()
                }
            }
            .environment(session)
        }
    }
}
