//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 01/12/2026.
//

import Foundation
import Vapor
import Fluent

final class Meal: Model, Content, @unchecked Sendable {
    static let schema = "meals"
    
    @ID(key: .id)
    var id: UUID?
    
    @Field(key: "type_meal")
    var type: MealType
    
    @Field(key: "date_meal")
    var date: Date
    
    @Field(key: "totalCalories_meal")
    var totalCalories: Double
    
    @Field(key: "totalProtein_meal")
    var totalProtein: Double
    
    @Field(key: "totalCarbs_meal")
    var totalCarbs: Double
    
    @Field(key: "totalFat_meal")
    var totalFat: Double
    
    @Parent(key: "user_id_meal")
    var user: User
    
    @Children(for: \.$meal)
    var mealFoods: [MealFood]
    
    @Siblings(through: MealFood.self, from: \.$meal, to: \.$food)
    var foods: [Food]
    
    init() {}
    
    init(
        id: UUID? = nil,
        type: MealType,
        date: Date,
        totalCalories: Double = 0,
        totalProtein: Double = 0,
        totalCarbs: Double = 0,
        totalFat: Double = 0,
        userID: User.IDValue
    ) {
        self.id = id
        self.type = type
        self.date = date
        self.totalCalories = totalCalories
        self.totalProtein = totalProtein
        self.totalCarbs = totalCarbs
        self.totalFat = totalFat
        self.$user.id = userID
    }
}
