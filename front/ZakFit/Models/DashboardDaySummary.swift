//
//  DashboardDaySummary.swift
//  ZakFit
//
//  Created by Canessane Ramya on 07/12/2026.
//

import Foundation

struct DashboardDaySummary: Codable, Sendable {
    let date: Date
    let consumed: MacroTotals
    let caloriesBurned: Double?
    let activityMinutes: Int?
    let sessions: Int?
}

struct MacroTotals: Codable, Sendable {
    let calories: Double
    let protein: Double
    let carbs: Double
    let fat: Double
}


