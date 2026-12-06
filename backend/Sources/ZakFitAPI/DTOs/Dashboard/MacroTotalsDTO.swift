//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 06/12/2026.
//

import Foundation
import Vapor

struct MacroTotalsDTO: Content {
    let calories: Double
    let protein: Double
    let carbs: Double
    let fat: Double
}
