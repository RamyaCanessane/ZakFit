//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 30/11/2026.
//

import Foundation
import Vapor
import Fluent

final class Food: Model, Content, @unchecked Sendable {
    static let schema = "foods"

    @ID(key: .id)
    var id: UUID?

    @Field(key: "name_food")
    var name: String

    @Field(key: "caloriesPer100g_food")
    var caloriesPer100g: Double

    @Field(key: "proteinPer100g_food")
    var proteinPer100g: Double

    @Field(key: "carbsPer100g_food")
    var carbsPer100g: Double

    @Field(key: "fatPer100g_food")
    var fatPer100g: Double
    
    @OptionalField(key: "unitWeight_food")
    var unitWeight: Double?

    @Field(key: "isCustom_food")
    var isCustom: Bool

    @OptionalParent(key: "createdBy_user_id_food")
    var createdByUser: User?
    
    @Siblings(through: MealFood.self, from: \.$food, to: \.$meal)
    var meals: [Meal]

    init() {}

    init(
        id: UUID? = nil,
        name: String,
        caloriesPer100g: Double,
        proteinPer100g: Double,
        carbsPer100g: Double,
        fatPer100g: Double,
        unitWeight: Double? = nil,
        isCustom: Bool = false,
        createdByUserID: UUID? = nil
    ) {
        self.id = id
        self.name = name
        self.caloriesPer100g = caloriesPer100g
        self.proteinPer100g = proteinPer100g
        self.carbsPer100g = carbsPer100g
        self.fatPer100g = fatPer100g
        self.unitWeight = unitWeight
        self.isCustom = isCustom
        self.$createdByUser.id = createdByUserID
    }
}
