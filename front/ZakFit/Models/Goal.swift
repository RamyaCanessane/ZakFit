//
//  Goal.swift
//  ZakFit
//
//  Created by Canessane Ramya on 07/12/2026.
//

import Foundation

struct Goal: Codable, Identifiable, Sendable {
    let id: UUID?
    let dailyCalories: Int?
    let dailyProtein: Int?
    let dailyCarbs: Int?
    let dailyFat: Int?
    let weeklyWorkouts: Int?
    let weeklyMinutes: Int?
    let dailyBurnedCalories: Int?
}
