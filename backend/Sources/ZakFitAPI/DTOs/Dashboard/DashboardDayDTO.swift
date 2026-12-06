//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 06/12/2026.
//

import Foundation
import Vapor

struct DashboardDayDTO: Content {
    let date: String
    let consumed: MacroTotalsDTO
    let caloriesBurned: Int
    let activityMinutes: Int
    let sessions: Int
}
