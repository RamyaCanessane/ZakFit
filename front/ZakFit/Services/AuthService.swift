//
//  AuthService.swift
//  ZakFit
//
//  Created by Canessane Ramya on 08/12/2026.
//

import Foundation

@MainActor
struct AuthService {
    private let api = APIService.shared

    // Renvoie le token JWT.
    func login(email: String, password: String) async throws -> String {
        let response: TokenResponse = try await api.request(
            "users/login",
            method: .post,
            body: LoginRequest(email: email, password: password),
            requiresAuth: false)
        return response.token
    }

    // L'API ne renvoie pas de token à l'inscription : il faut ensuite se connecter.
    func register(lastname: String, firstname: String,
                  email: String, password: String) async throws {
        let _: UserResponse = try await api.request(
            "users",
            method: .post,
            body: CreateUserRequest(lastname: lastname,
                                    firstname: firstname,
                                    email: email,
                                    password: password),
            requiresAuth: false)
    }
}
