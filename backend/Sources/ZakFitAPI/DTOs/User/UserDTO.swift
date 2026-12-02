//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 01/12/2026.
//

import Vapor

struct UserDTO: Content {
    let id: UUID
    let lastname: String
    let firstname: String
    let email: String
    let height: Int?
    let weight: Double?
    let healthGoal: UserHealthGoal?
    let dietPreference: String?
}

extension User {
    func toDTO() throws -> UserDTO {
        return UserDTO(
            id: try requireID(),
            lastname: lastname,
            firstname: firstname,
            email: email,
            height: height,
            weight: weight,
            healthGoal: healthGoal,
            dietPreference: dietPreference
        )
    }
}
