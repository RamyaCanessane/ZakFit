//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 05/12/2026.
//

import Foundation
import Vapor

struct NotificationDTO: Content {
    let id: UUID
    let type: NotificationType
    let message: String
    let scheduledAt: Date
    let isRead: Bool
}

extension Notification {
    func toDTO() throws -> NotificationDTO {
        NotificationDTO(
            id: try requireID(),
            type: type,
            message: message,
            scheduledAt: scheduledAt,
            isRead: isRead
        )
    }
}
