//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 02/12/2026.
//

import Foundation
import Vapor

struct FoodDTO: Content {
    let id: UUID
    let name: String
    let caloriesPer100g: Double
    let proteinPer100g: Double
    let carbsPer100g: Double
    let fatPer100g: Double
    let unitWeight: Double?
    let isCustom: Bool
    let createdByUserID: UUID?
}

extension Food {
    func toDTO() throws -> FoodDTO {
        FoodDTO(
            id: try requireID(),
            name: name,
            caloriesPer100g: caloriesPer100g,
            proteinPer100g: proteinPer100g,
            carbsPer100g: carbsPer100g,
            fatPer100g: fatPer100g,
            unitWeight: unitWeight,
            isCustom: isCustom,
            createdByUserID: $createdByUser.id
        )
    }
}
