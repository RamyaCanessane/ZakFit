//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 01/12/2026.
//

import Foundation
import Vapor
import Fluent

final class Activity: Model, Content, @unchecked Sendable {
    static let schema = "activities"
    
    @ID(key: .id)
    var id: UUID?
    
    @Field(key: "type_activity")
    var type: ActivityType
    
    @Field(key: "date_activity")
    var date: Date
    
    @Field(key: "duration_activity")
    var duration: Int
    
    @OptionalField(key: "caloriesBurned_activity")
    var caloriesBurned: Int?
    
    @Parent(key: "user_id_activity")
    var user: User
    
    init() {}
    
    init(
        id: UUID? = nil,
        type: ActivityType,
        date: Date,
        duration: Int,
        caloriesBurned: Int? = nil,
        userID: User.IDValue
    ) {
        self.id = id
        self.type = type
        self.date = date
        self.duration = duration
        self.caloriesBurned = caloriesBurned
        self.$user.id = userID
    }
}
