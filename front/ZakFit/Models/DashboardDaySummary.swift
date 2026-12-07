//
//  DashboardDaySummary.swift
//  ZakFit
//
//  Created by Canessane Ramya on 07/12/2026.
//

import Foundation

struct DashboardDaySummary: Codable, Sendable {
    let date: String?
    let consumedCalories: Double?
    let consumedProtein: Double?
    let consumedCarbs: Double?
    let consumedFat: Double?
    let burnedCalories: Double?
    let activityMinutes: Int?
    let workoutsCount: Int?
}

