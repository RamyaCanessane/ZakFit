//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 30/11/2026.
//

import Foundation
import Vapor

enum UserHealthGoal: String, Codable, CaseIterable {
    case weightLoss = "Perte de poids"
    case weightGain = "Prise de masse"
    case maintenance = "Maintien"
}

