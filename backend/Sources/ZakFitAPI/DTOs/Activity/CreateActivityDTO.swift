//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 04/12/2026.
//

import Foundation
import Vapor

struct CreateActivityDTO: Content, Validatable {
    var type: ActivityType
    var date: Date
    var duration: Int
    var caloriesBurned: Int?

    static func validations(_ validations: inout Validations) {
        validations.add("duration", as: Int.self, is: .range(0...))
        validations.add("caloriesBurned", as: Int.self, is: .range(0...), required: false)
    }
}
