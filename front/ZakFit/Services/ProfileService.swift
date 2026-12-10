//
//  ProfileService.swift
//  ZakFit
//
//  Created by Canessane Ramya on 10/12/2026.
//

import Foundation

@MainActor
struct ProfileService {
    private let api = APIService.shared

    func fetchProfile() async throws -> UserResponse {
        try await api.request("users/profile")
    }

    func update(_ request: UpdateUserProfileRequest) async throws -> UserResponse {
        try await api.request("users/profile", method: .put, body: request)
    }
}
