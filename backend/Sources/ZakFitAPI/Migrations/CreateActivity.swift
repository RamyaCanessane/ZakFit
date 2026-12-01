//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 01/12/2026.
//

import Foundation
import Fluent

struct CreateActivity: AsyncMigration {
    func prepare(on database: any Database) async throws {
        try await database.schema(Activity.schema)
            .id()
            .field("type_activity", .string, .required)
            .field("date_activity", .date, .required)
            .field("duration_activity", .int, .required)
            .field("caloriesBurned_activity", .int)
            .field("user_id_activity", .uuid, .required, .references(User.schema, .id))
            .create()
    }

    func revert(on database: any Database) async throws {
        try await database.schema(Activity.schema).delete()
    }
}
