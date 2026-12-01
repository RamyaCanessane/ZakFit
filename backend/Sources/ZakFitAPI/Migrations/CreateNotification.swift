//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 01/12/2026.
//

import Foundation
import Fluent

struct CreateNotification: AsyncMigration {
    func prepare(on database: any Database) async throws {
        try await database.schema(Notification.schema)
            .id()
            .field("type_notification", .string, .required)
            .field("message_notification", .string, .required)
            .field("scheduledAt_notification", .datetime, .required)
            .field("isRead_notification", .bool, .required)
            .field("user_id_notification", .uuid, .required, .references(User.schema, .id))
            .create()
    }

    func revert(on database: any Database) async throws {
        try await database.schema(Notification.schema).delete()
    }
}
