//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 03/12/2026.
//

import Foundation
import Vapor

struct MealItemRequestDTO: Content {
    var foodID: UUID
    var quantity: Double
    var unit: MealFoodUnit?
}
