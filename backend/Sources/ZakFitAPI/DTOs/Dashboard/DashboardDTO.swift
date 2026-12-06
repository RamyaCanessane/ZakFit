//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 06/12/2026.
//

import Foundation
import Vapor

struct DashboardDTO: Content {
    let date: String
    let weekStart: String
    let weekEnd: String
    let today: DashboardDayDTO
    let week: [DashboardDayDTO]
    let weekTotals: DashboardDayDTO
    let sessionsByType: [SessionsByTypeDTO]
    let goals: GoalDTO?
    let progress: DashboardProgressDTO
}
