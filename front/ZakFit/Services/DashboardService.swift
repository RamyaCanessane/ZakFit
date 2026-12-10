//
//  DashboardService.swift
//  ZakFit
//
//  Created by Canessane Ramya on 10/12/2026.
//

import Foundation

@MainActor
struct DashboardService {
    private let api = APIService.shared

    func fetchDashboard(date: Date) async throws -> Dashboard {
        try await api.request(
            "dashboard",
            query: [URLQueryItem(name: "date", value: MealDay.queryString(for: date))])
    }
}
