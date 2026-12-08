//
//  ActivityService.swift
//  ZakFit
//
//  Created by Canessane Ramya on 08/12/2026.
//

import Foundation

@MainActor
struct ActivityService {
    private let api = APIService.shared

    func fetchActivities() async throws -> [Activity] {
        try await api.request("activities")
    }

    func create(type: ActivityType, duration: Int, caloriesBurned: Int?) async throws {
        let _: Activity = try await api.request(
            "activities",
            method: .post,
            body: CreateActivityRequest(
                type: type,
                date: .now,
                duration: duration,
                caloriesBurned: caloriesBurned
            )
        )
    }
}
