//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 01/12/2026.
//

import Foundation
import Fluent

struct CreateMeal: AsyncMigration {
    func prepare(on database: any Database) async throws {
        try await database.schema(Meal.schema)
            .id()
            .field("type_meal", .string, .required)
            .field("date_meal", .date, .required)
            .field("totalCalories_meal", .double, .required)
            .field("totalProtein_meal", .double, .required)
            .field("totalCarbs_meal", .double, .required)
            .field("totalFat_meal", .double, .required)
            .field("user_id_meal", .uuid, .required, .references(User.schema, .id))
            .create()
    }

    func revert(on database: any Database) async throws {
        try await database.schema(Meal.schema).delete()
    }
}
