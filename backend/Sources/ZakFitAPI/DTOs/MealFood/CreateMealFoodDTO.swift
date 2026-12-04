//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 04/12/2026.
//

import Foundation
import Vapor

struct CreateMealFoodDTO: Content {
    let foodID: UUID
    let quantity: Double
    let unit: String
}
