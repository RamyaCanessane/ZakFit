//
//  SessionManager.swift
//  ZakFit
//
//  Created by Canessane Ramya on 08/12/2026.
//

import Foundation

@Observable
final class SessionManager {
    private(set) var isAuthenticated: Bool

    private let authService = AuthService()

    init() {
        isAuthenticated = KeychainService.read(for: KeychainService.tokenKey) != nil
        APIService.shared.onUnauthorized = { [weak self] in self?.logout() }
    }

    func login(email: String, password: String) async throws {
        let token = try await authService.login(email: email, password: password)
        KeychainService.save(token, for: KeychainService.tokenKey)
        isAuthenticated = true
    }

    func logout() {
        KeychainService.delete(for: KeychainService.tokenKey)
        isAuthenticated = false
    }
}
