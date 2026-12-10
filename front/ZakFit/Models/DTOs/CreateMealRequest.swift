//
//  CreateMealRequest.swift
//  ZakFit
//
//  Created by Canessane Ramya on 10/12/2026.
//

import Foundation

struct MealItemRequest: Encodable {
    let foodID: UUID
    let quantity: Double
    let unit: MealFoodUnit
}

struct CreateMealRequest: Encodable {
    let type: MealType
    let date: Date
    let items: [MealItemRequest]
}
