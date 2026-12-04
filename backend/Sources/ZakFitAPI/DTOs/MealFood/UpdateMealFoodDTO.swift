//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 04/12/2026.
//

import Foundation
import Vapor

struct UpdateMealFoodDTO: Content {
    let quantity: Double?
    let unit: String?
}
