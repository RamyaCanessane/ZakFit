//
//  UpdateUserProfileRequest.swift
//  ZakFit
//
//  Created by Canessane Ramya on 10/12/2026.
//

import Foundation
import Foundation

struct UpdateUserProfileRequest: Encodable {
    let lastname: String?
    let firstname: String?
    let email: String?
    let height: Int?
    let weight: Double?
    let healthGoal: UserHealthGoal?
    let dietPreference: String?
}
