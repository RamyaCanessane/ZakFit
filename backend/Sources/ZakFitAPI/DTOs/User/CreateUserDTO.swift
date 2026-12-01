//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 01/12/2026.
//

import Foundation
import Vapor

struct CreateUserDTO: Content, Validatable {
    let lastname: String
    let firstname: String
    let email: String
    let password: String

    static func validations(_ validations: inout Validations) {
        validations.add("lastname", as: String.self, is: !.empty && .count(...50))
        validations.add("firstname", as: String.self, is: !.empty && .count(...50))
        validations.add("email", as: String.self, is: .email && .count(...100))
        validations.add("password", as: String.self, is: .count(8...72))
    }

    func toModel(passwordHash: String) -> User {
        User(lastname: lastname, firstname: firstname,
             email: email, passwordHash: passwordHash)
    }
}
