//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 01/12/2026.
//

import Foundation
import Fluent

struct CreateGoal: AsyncMigration {
    func prepare(on database: any Database) async throws {
        try await database.schema(Goal.schema)
            .id()
            .field("dailyCalories_goal", .int)
            .field("dailyProtein_goal", .int)
            .field("dailyCarbs_goal", .int)
            .field("dailyFat_goal", .int)
            .field("weeklyWorkouts_goal", .int)
            .field("weeklyMinutes_goal", .int)
            .field("dailyBurnedCalories_goal", .int)
            .field("createdAt_goal", .date, .required)
            .field("user_id_goal", .uuid, .required, .references(User.schema, .id))
            .create()
    }

    func revert(on database: any Database) async throws {
        try await database.schema(Goal.schema).delete()
    }
}
