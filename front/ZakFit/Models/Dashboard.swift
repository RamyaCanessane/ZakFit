//
//  Dashboard.swift
//  ZakFit
//
//  Created by Canessane Ramya on 10/12/2026.
//

import Foundation

struct Dashboard: Codable, Sendable {
    let today: DashboardDaySummary
    let week: [DashboardDaySummary]
    let goals: Goal?
}
