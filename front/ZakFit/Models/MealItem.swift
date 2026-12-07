//
//  MealFoodItem.swift
//  ZakFit
//
//  Created by Canessane Ramya on 07/12/2026.
//

import Foundation

struct MealItem: Codable, Sendable, Identifiable {
    let foodID: UUID
    let name: String
    let quantity: Double
    let unit: MealFoodUnit
    
    var id: UUID { foodID }
}
