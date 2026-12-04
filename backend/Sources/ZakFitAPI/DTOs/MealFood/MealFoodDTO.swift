//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 04/12/2026.
//

import Foundation
import Vapor

struct MealFoodDTO: Content {
    let id: UUID
    let mealID: UUID
    let foodID: UUID
    let quantity: Double
    let unit: String
}

extension MealFood {
    func toDTO() throws -> MealFoodDTO {
        MealFoodDTO(
            id: try requireID(),
            mealID: $meal.id,
            foodID: $food.id,
            quantity: quantity,
            unit: unit.rawValue
        )
    }
}
