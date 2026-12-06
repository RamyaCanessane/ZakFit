//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 06/12/2026.
//

import Foundation
import Vapor

// Pourcentages d'atteinte des objectifs (nil si l'objectif n'est pas défini)
struct DashboardProgressDTO: Content {
    let caloriesPercent: Int?
    let proteinPercent: Int?
    let carbsPercent: Int?
    let fatPercent: Int?
    let burnedCaloriesPercent: Int?
    let weeklyMinutesPercent: Int?
    let weeklyWorkoutsPercent: Int?
}
