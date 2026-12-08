//
//  UserResponse.swift
//  ZakFit
//
//  Created by Canessane Ramya on 08/12/2026.
//

import Foundation

struct UserResponse: Decodable, Identifiable {
    let id: UUID
    let lastname: String
    let firstname: String
    let email: String
    let height: Int?
    let weight: Double?
    let healthGoal: UserHealthGoal?
    let dietPreference: String?
}
