//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 04/12/2026.
//

import Foundation
import Vapor

struct ActivityDTO: Content {
    let id: UUID
    let type: ActivityType
    let date: Date
    let duration: Int
    let caloriesBurned: Int?
}

extension Activity {
    func toDTO() throws -> ActivityDTO {
        ActivityDTO(
            id: try requireID(),
            type: type,
            date: date,
            duration: duration,
            caloriesBurned: caloriesBurned
        )
    }
}
