//
//  FoodService.swift
//  ZakFit
//
//  Created by Canessane Ramya on 09/12/2026.
//

import Foundation

@MainActor
struct FoodService {
    private let api = APIService.shared

    func fetchFoods(search: String? = nil) async throws -> [Food] {
        var query: [URLQueryItem] = []
        if let search, !search.isEmpty {
            query.append(URLQueryItem(name: "search", value: search))
        }
        return try await api.request("foods", query: query)
    }

    func create(name: String, calories: Double, protein: Double,
                carbs: Double, fat: Double) async throws -> Food {
        try await api.request(
            "foods",
            method: .post,
            body: CreateFoodRequest(name: name,
                                    caloriesPer100g: calories,
                                    proteinPer100g: protein,
                                    carbsPer100g: carbs,
                                    fatPer100g: fat))
    }
}
