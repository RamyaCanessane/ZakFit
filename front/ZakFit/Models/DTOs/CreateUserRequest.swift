//
//  CreateUserRequest.swift
//  ZakFit
//
//  Created by Canessane Ramya on 08/12/2026.
//

import Foundation

struct CreateUserRequest: Encodable {
    let lastname: String
    let firstname: String
    let email: String
    let password: String
}
