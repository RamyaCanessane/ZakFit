//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 01/12/2026.
//

import Foundation
import Vapor
import Fluent

final class Goal: Model, Content, @unchecked Sendable {
    static let schema = "goals"
    
    @ID(key: .id)
    var id: UUID?
    
    @OptionalField(key: "dailyCalories_goal")
    var dailyCalories: Int?
    
    @OptionalField(key: "dailyProtein_goal")
    var dailyProtein: Int?
    
    @OptionalField(key: "dailyCarbs_goal")
    var dailyCarbs: Int?
    
    @OptionalField(key: "dailyFat_goal")
    var dailyFat: Int?
    
    @OptionalField(key: "weeklyWorkouts_goal")
    var weeklyWorkouts: Int?
    
    @OptionalField(key: "weeklyMinutes_goal")
    var weeklyMinutes: Int?
    
    @OptionalField(key: "dailyBurnedCalories_goal")
    var dailyBurnedCalories: Int?
    
    @Timestamp(key: "createdAt_goal", on: .create)
    var createdAt: Date?
    
    @Parent(key: "user_id_goal")
    var user: User
    
    init() {}
    
    init(
        id: UUID? = nil,
        dailyCalories: Int? = nil,
        dailyProtein: Int? = nil,
        dailyCarbs: Int? = nil,
        dailyFat: Int? = nil,
        weeklyWorkouts: Int? = nil,
        weeklyMinutes: Int? = nil,
        dailyBurnedCalories: Int? = nil,
        userID: User.IDValue
    ) {
        self.id = id
        self.dailyCalories = dailyCalories
        self.dailyProtein = dailyProtein
        self.dailyCarbs = dailyCarbs
        self.dailyFat = dailyFat
        self.weeklyWorkouts = weeklyWorkouts
        self.weeklyMinutes = weeklyMinutes
        self.dailyBurnedCalories = dailyBurnedCalories
        self.$user.id = userID
    }
}
