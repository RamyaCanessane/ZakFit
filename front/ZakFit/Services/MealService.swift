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

    func create(type: MealType, date: Date, items: [MealItemRequest]) async throws {
        let _: Meal = try await api.request(
            "meals",
            method: .post,
            body: CreateMealRequest(type: type,
                                    date: MealDay.utcMidnight(for: date),
                                    items: items))
    }
    
    func delete(id: UUID) async throws {
        try await api.requestNoContent("meals/\(id.uuidString)", method: .delete)
    }
}
