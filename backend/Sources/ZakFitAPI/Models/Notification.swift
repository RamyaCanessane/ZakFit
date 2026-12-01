//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 01/12/2026.
//

import Foundation
import Vapor
import Fluent

final class Notification: Model, Content, @unchecked Sendable {
    static let schema = "notifications"
    
    @ID(key: .id)
    var id: UUID?
    
    @Field(key: "type_notification")
    var type: NotificationType
    
    @Field(key: "message_notification")
    var message: String
    
    @Field(key: "scheduledAt_notification")
    var scheduledAt: Date
    
    @Field(key: "isRead_notification")
    var isRead: Bool
    
    @Parent(key: "user_id_notification")
    var user: User
    
    init() {}
    
    init(
        id: UUID? = nil,
        type: NotificationType,
        message: String,
        scheduledAt: Date,
        isRead: Bool = false,
        userID: User.IDValue
    ) {
        self.id = id
        self.type = type
        self.message = message
        self.scheduledAt = scheduledAt
        self.isRead = isRead
        self.$user.id = userID
    }
}
