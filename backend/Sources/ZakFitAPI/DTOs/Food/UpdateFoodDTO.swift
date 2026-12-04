//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 02/12/2026.
//

import Foundation
import Vapor

struct UpdateFoodDTO: Content, Validatable {
    var name: String?
    var caloriesPer100g: Double?
    var proteinPer100g: Double?
    var carbsPer100g: Double?
    var fatPer100g: Double?
    var unitWeight: Double?

    static func validations(_ validations: inout Validations) {
        validations.add("name", as: String.self, is: !.empty && .count(...100), required: false)
        validations.add("caloriesPer100g", as: Double.self, is: .range(0...9999.99), required: false)
        validations.add("proteinPer100g", as: Double.self, is: .range(0...999.99), required: false)
        validations.add("carbsPer100g", as: Double.self, is: .range(0...999.99), required: false)
        validations.add("fatPer100g", as: Double.self, is: .range(0...999.99), required: false)
        validations.add("unitWeight", as: Double.self, is: .range(0.01...), required: false)
    }
}
