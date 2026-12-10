//
//  UserHealthGoal.swift
//  ZakFit
//
//  Created by Canessane Ramya on 07/12/2026.
//

import Foundation

enum UserHealthGoal: String, Codable, CaseIterable {
    case weightLoss = "Perte de poids"
    case weightGain = "Prise de masse"
    case maintenance = "Maintien du poids"
}
