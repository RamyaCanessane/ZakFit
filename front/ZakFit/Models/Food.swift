//
//  Food.swift
//  ZakFit
//
//  Created by Canessane Ramya on 07/12/2026.
//

import Foundation

struct Food: Codable, Identifiable, Sendable {
    let id: UUID
    let name: String
    let caloriesPer100g: Double
    let proteinPer100g: Double
    let carbsPer100g: Double
    let fatPer100g: Double
    let unitWeight: Double?
    let isCustom: Bool?
}
