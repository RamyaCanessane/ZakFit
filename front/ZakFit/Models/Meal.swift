//
//  Meal.swift
//  ZakFit
//
//  Created by Canessane Ramya on 07/12/2026.
//

import Foundation

struct Meal: Codable, Identifiable, Sendable {
    let id: UUID
    let type: MealType
    let date: String
    let totalCalories: Double
    let totalProtein: Double
    let totalCarbs: Double
    let totalFat: Double
    let foods: [MealFoodItem]?
}
