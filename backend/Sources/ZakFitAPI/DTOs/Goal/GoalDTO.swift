//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 03/12/2026.
//

import Foundation
import Vapor

struct GoalDTO: Content {
    let id: UUID
    let dailyCalories: Int?
    let dailyProtein: Int?
    let dailyCarbs: Int?
    let dailyFat: Int?
    let weeklyWorkouts: Int?
    let weeklyMinutes: Int?
    let dailyBurnedCalories: Int?
    let createdAt: Date?
}

extension Goal {
    func toDTO() throws -> GoalDTO {
        GoalDTO(
            id: try requireID(),
            dailyCalories: dailyCalories,
            dailyProtein: dailyProtein,
            dailyCarbs: dailyCarbs,
            dailyFat: dailyFat,
            weeklyWorkouts: weeklyWorkouts,
            weeklyMinutes: weeklyMinutes,
            dailyBurnedCalories: dailyBurnedCalories,
            createdAt: createdAt
        )
    }
}
