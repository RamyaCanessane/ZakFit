//
//  CreateActivityRequest.swift
//  ZakFit
//
//  Created by Canessane Ramya on 08/12/2026.
//

import Foundation

struct CreateActivityRequest: Encodable {
    let type: ActivityType
    let date: Date
    let duration: Int
    let caloriesBurned: Int?
}
