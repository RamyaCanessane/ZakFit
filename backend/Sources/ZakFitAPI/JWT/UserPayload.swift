//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 01/12/2026.
//

import Foundation
import Vapor
import JWT

struct UserPayload: JWTPayload, Authenticatable {
    var id: UUID
    var expiration: Date

    init(id: UUID) {
        self.id = id
        self.expiration = .now.addingTimeInterval(60 * 60 * 24) // 24 h
    }

    func verify(using algorithm: some JWTAlgorithm) async throws {
        guard expiration > .now else {
            throw Abort(.unauthorized, reason: "Token expiré.")
        }
    }
}
