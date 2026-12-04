//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 03/12/2026.
//

import Foundation
import Vapor

struct UpdateMealDTO: Content, Validatable {
    var type: MealType?
    var date: Date?
    var items: [MealItemRequestDTO]?

    static func validations(_ validations: inout Validations) {
        validations.add("items", as: [MealItemRequestDTO].self, is: !.empty, required: false)
    }
}
