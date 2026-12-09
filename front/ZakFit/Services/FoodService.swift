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
}
