//
//  MealService.swift
//  ZakFit
//
//  Created by Canessane Ramya on 09/12/2026.
//

import Foundation

@MainActor
struct MealService {
    private let api = APIService.shared

    func fetchMeals(date: Date) async throws -> [Meal] {
        try await api.request(
            "meals",
            query: [URLQueryItem(name: "date", value: MealDay.queryString(for: date))])
    }
}
