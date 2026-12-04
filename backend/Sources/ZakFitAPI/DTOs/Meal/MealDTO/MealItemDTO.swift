//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 03/12/2026.
//

import Foundation
import Vapor

struct MealItemDTO: Content {
    let foodID: UUID
    let name: String
    let quantity: Double
    let unit: MealFoodUnit
}
