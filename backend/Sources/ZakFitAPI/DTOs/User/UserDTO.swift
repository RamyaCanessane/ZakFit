//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 01/12/2026.
//

import Foundation
import Vapor

struct UserDTO: Content {
    let id: UUID
    let lastname: String
    let firstname: String
    let email: String
}

extension User {
    func toDTO() throws -> UserDTO {
        return UserDTO(
            id: try requireID(),
            lastname: lastname,
            firstname: firstname,
            email: email
        )
    }
}
