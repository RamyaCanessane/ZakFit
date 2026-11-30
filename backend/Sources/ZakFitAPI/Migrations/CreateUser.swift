//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 30/11/2026.
//

import Foundation
import Fluent

struct CreateUser: AsyncMigration {
    func prepare(on database: Database) async throws {
        try await database.schema(User.schema)
            .id()
            .field("lastname_user", .string, .required)
            .field("firstname_user", .string, .required)
            .field("email_user", .string, .required)
            .field("passwordHash_user", .string, .required)
            .field("birthdate_user", .datetime)
            .field("gender_user", .string)
            .field("height_user", .int)
            .field("weight_user", .double)
            .field("healthGoal_user", .string)
            .field("dietPreference_user", .string)
            .field("createdAt_user", .datetime)
            .unique(on: "email_user")
            .create()
    }

    func revert(on database: Database) async throws {
        try await database.schema(User.schema).delete()
    }
}
