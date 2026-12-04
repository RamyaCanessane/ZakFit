//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 03/12/2026.
//

import Foundation
import Vapor

struct MealDTO: Content {
    let id: UUID
    let type: MealType
    let date: Date
    let totalCalories: Double
    let totalProtein: Double
    let totalCarbs: Double
    let totalFat: Double
    let items: [MealItemDTO]
}

extension MealFood {
    func toDTO() throws -> MealItemDTO {
        MealItemDTO(
            foodID: $food.id,
            name: food.name,
            quantity: quantity,
            unit: unit
        )
    }
}

extension Meal {
    // Les mealFoods et leurs aliments doivent être chargés (with)
    func toDTO() throws -> MealDTO {
        MealDTO(
            id: try requireID(),
            type: type,
            date: date,
            totalCalories: totalCalories,
            totalProtein: totalProtein,
            totalCarbs: totalCarbs,
            totalFat: totalFat,
            items: try mealFoods.map { try $0.toDTO() }
        )
    }
}
