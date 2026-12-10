//
//  CreateFoodRequest.swift
//  ZakFit
//
//  Created by Canessane Ramya on 10/12/2026.
//

import Foundation

struct CreateFoodRequest: Encodable {
    let name: String
    let caloriesPer100g: Double
    let proteinPer100g: Double
    let carbsPer100g: Double
    let fatPer100g: Double
}
