//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 01/12/2026.
//

import Foundation
import Fluent

struct CreateMealFood: AsyncMigration {
    func prepare(on database: any Database) async throws {
        try await database.schema(MealFood.schema)
            .id()
            .field("meal_id_mealFood", .uuid, .required, .references(Meal.schema, .id))
            .field("food_id_mealFood", .uuid, .required, .references(Food.schema, .id))
            .field("quantity_mealFood", .double, .required)
            .field("unit_mealFood", .string, .required)
            .unique(on: "meal_id_mealFood", "food_id_mealFood")
            .create()
    }

    func revert(on database: any Database) async throws {
        try await database.schema(MealFood.schema).delete()
    }
}
