//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 01/12/2026.
//

import Foundation
import Vapor
import Fluent

final class MealFood: Model, Content, @unchecked Sendable {
    static let schema = "meals_foods"
    
    @ID(key: .id)
    var id: UUID?
    
    @Parent(key: "meal_id_mealFood")
    var meal: Meal
    
    @Parent(key: "food_id_mealFood")
    var food: Food
    
    @Field(key: "quantity_mealFood")
    var quantity: Double
    
    @Field(key: "unit_mealFood")
    var unit: MealFoodUnit
    
    init() {}
    
    init(
        id: UUID? = nil,
        mealID: Meal.IDValue,
        foodID: Food.IDValue,
        quantity: Double,
        unit: MealFoodUnit
    ) {
        self.id = id
        self.$meal.id = mealID
        self.$food.id = foodID
        self.quantity = quantity
        self.unit = unit
    }
}
