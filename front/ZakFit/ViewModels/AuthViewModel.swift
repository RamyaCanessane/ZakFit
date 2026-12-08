//
//  AuthViewModel.swift
//  ZakFit
//
//  Created by Canessane Ramya on 08/12/2026.
//

import Foundation
import Observation

@Observable
final class AuthViewModel {
    var mode: AuthMode = .login
    var lastname = ""
    var firstname = ""
    var email = ""
    var password = ""

    var isLoading = false
    var errorMessage: String?
    var infoMessage: String?

    private let authService = AuthService()

    func login(session: SessionManager) async {
        resetMessages()
        isLoading = true
        defer { isLoading = false }
        do {
            try await session.login(email: cleanEmail, password: password)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func register() async {
        resetMessages()
        isLoading = true
        defer { isLoading = false }
        do {
            try await authService.register(
                lastname: lastname.trimmingCharacters(in: .whitespaces),
                firstname: firstname.trimmingCharacters(in: .whitespaces),
                email: cleanEmail,
                password: password)
            lastname = ""
            firstname = ""
            password = ""
            mode = .login
            infoMessage = "Compte créé. Connecte-toi."
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    private var cleanEmail: String {
        email.trimmingCharacters(in: .whitespaces)
    }

    private func resetMessages() {
        errorMessage = nil
        infoMessage = nil
    }
}
