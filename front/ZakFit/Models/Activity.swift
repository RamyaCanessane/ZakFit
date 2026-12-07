//
//  Activity.swift
//  ZakFit
//
//  Created by Canessane Ramya on 07/12/2026.
//

import Foundation

struct Activity: Codable, Identifiable, Sendable {
    let id: UUID
    let type: ActivityType
    let date: Date
    let duration: Int
    let caloriesBurned: Int?
}



