//
//  MealFoodItem.swift
//  ZakFit
//
//  Created by Canessane Ramya on 07/12/2026.
//

import Foundation

struct MealFoodItem: Codable, Identifiable, Sendable {
    let id: UUID
    let food: Food?
    let foodID: UUID?
    let quantity: Double
    let unit: MealFoodUnit
}
