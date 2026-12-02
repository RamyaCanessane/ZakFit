//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 02/12/2026.
//

import Foundation
import Vapor

struct UpdateUserProfileDTO: Content, Validatable {
    var lastname: String?
    var firstname: String?
    var email: String?
    var password: String?
    var height: Int?
    var weight: Double?
    var healthGoal: UserHealthGoal?
    var dietPreference: String?

    static func validations(_ validations: inout Validations) {
        validations.add("lastname", as: String.self, is: !.empty && .count(...50), required: false)
        validations.add("firstname", as: String.self, is: !.empty && .count(...50), required: false)
        validations.add("email", as: String.self, is: .email && .count(...100), required: false)
        validations.add("password", as: String.self, is: .count(8...), required: false)
        validations.add("dietPreference", as: String.self, is: .count(...30), required: false)
        validations.add("height", as: Int.self, is: .range(1...300), required: false)
        validations.add("weight", as: Double.self, is: .range(0.1...500), required: false)
    }
}
