//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 01/12/2026.
//

import Foundation
import Fluent

struct CreateFood: AsyncMigration {
    func prepare(on database: any Database) async throws {
        try await database.schema(Food.schema)
            .id()
            .field("name_food", .string, .required)
            .field("caloriesPer100g_food", .double, .required)
            .field("proteinPer100g_food", .double, .required)
            .field("carbsPer100g_food", .double, .required)
            .field("fatPer100g_food", .double, .required)
            .field("unitWeight_food", .double)
            .field("isCustom_food", .bool, .required)
            .field("createdBy_user_id_food", .uuid, .references(User.schema, .id))
            .create()
    }

    func revert(on database: any Database) async throws {
        try await database.schema(Food.schema).delete()
    }
}
