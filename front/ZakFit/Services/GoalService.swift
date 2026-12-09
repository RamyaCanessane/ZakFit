//
//  GoalService.swift
//  ZakFit
//
//  Created by Canessane Ramya on 09/12/2026.
//

import Foundation

@MainActor
struct GoalService {
    private let api = APIService.shared

    func fetchCurrentGoal() async throws -> Goal? {
        do {
            let goal: Goal = try await api.request("goals/current")
            return goal
        } catch APIError.server(let status, _) where status == 404 {
            return nil
        }
    }
}
