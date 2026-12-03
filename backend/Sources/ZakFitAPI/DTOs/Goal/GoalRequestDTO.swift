//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 03/12/2026.
//

import Foundation
import Vapor

struct GoalRequestDTO: Content, Validatable {
    var dailyCalories: Int?
    var dailyProtein: Int?
    var dailyCarbs: Int?
    var dailyFat: Int?
    var weeklyWorkouts: Int?
    var weeklyMinutes: Int?
    var dailyBurnedCalories: Int?

    static func validations(_ validations: inout Validations) {
        validations.add("dailyCalories", as: Int.self, is: .range(0...), required: false)
        validations.add("dailyProtein", as: Int.self, is: .range(0...), required: false)
        validations.add("dailyCarbs", as: Int.self, is: .range(0...), required: false)
        validations.add("dailyFat", as: Int.self, is: .range(0...), required: false)
        validations.add("weeklyWorkouts", as: Int.self, is: .range(0...), required: false)
        validations.add("weeklyMinutes", as: Int.self, is: .range(0...), required: false)
        validations.add("dailyBurnedCalories", as: Int.self, is: .range(0...), required: false)
    }
}
