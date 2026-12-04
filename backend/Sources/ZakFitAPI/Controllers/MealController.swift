//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 04/12/2026.
//

import Foundation
import Fluent
import Vapor

struct MealController: RouteCollection {
    func boot(routes: any RoutesBuilder) throws {
        let meals = routes
            .grouped("meals")
            .grouped(JWTMiddleware())

        meals.get(use: index)                   // GET /meals?date=AAAA-MM-JJ
        meals.post(use: create)                 // POST /meals
        meals.get(":mealID", use: show)         // GET /meals/:mealID
        meals.put(":mealID", use: update)       // PUT /meals/:mealID
        meals.delete(":mealID", use: delete)    // DELETE /meals/:mealID
    }

    // MARK: - Helpers

    private struct Totals {
        var calories = 0.0
        var protein = 0.0
        var carbs = 0.0
        var fat = 0.0
    }

    private static var utc: Calendar {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(identifier: "UTC")!
        return calendar
    }

    // La date du repas est stockée sans heure (jour en UTC)
    private func startOfDay(_ date: Date) -> Date {
        Self.utc.startOfDay(for: date)
    }

    private func parseDay(_ string: String) -> Date? {
        let formatter = DateFormatter()
        formatter.calendar = Self.utc
        formatter.timeZone = TimeZone(identifier: "UTC")
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.date(from: string)
    }

    private func round2(_ value: Double) -> Double {
        (value * 100).rounded() / 100
    }

    // Vérifie les aliments et calcule les totaux du repas
    private func computeTotals(_ items: [MealItemRequestDTO], userID: UUID, on db: any Database) async throws -> Totals {
        guard !items.isEmpty else {
            throw Abort(.badRequest, reason: "Un repas doit contenir au moins un aliment.")
        }

        for item in items {
            guard item.quantity > 0 else {
                throw Abort(.badRequest, reason: "La quantité doit être strictement positive.")
            }
        }

        let foodIDs = Array(Set(items.map { $0.foodID }))
        let foods = try await Food.query(on: db)
            .filter(\.$id ~~ foodIDs)
            .all()
        let foodsByID = Dictionary(uniqueKeysWithValues: foods.compactMap { food in
            food.id.map { ($0, food) }
        })

        var totals = Totals()
        for item in items {
            // Aliment système ou aliment personnalisé de l'utilisateur
            guard let food = foodsByID[item.foodID],
                  !food.isCustom || food.$createdByUser.id == userID else {
                throw Abort(.notFound, reason: "Aliment introuvable.")
            }

            // Conversion de la quantité en grammes
            let grams: Double
            switch item.unit ?? .gram {
            case .gram:
                grams = item.quantity
            case .piece:
                guard let unitWeight = food.unitWeight else {
                    throw Abort(.badRequest, reason: "L'aliment « \(food.name) » ne peut pas être saisi en unités.")
                }
                grams = item.quantity * unitWeight
            }

            let factor = grams / 100
            totals.calories += food.caloriesPer100g * factor
            totals.protein += food.proteinPer100g * factor
            totals.carbs += food.carbsPer100g * factor
            totals.fat += food.fatPer100g * factor
        }

        totals.calories = round2(totals.calories)
        totals.protein = round2(totals.protein)
        totals.carbs = round2(totals.carbs)
        totals.fat = round2(totals.fat)
        return totals
    }

    // Repas de l'utilisateur uniquement
    private func findMeal(_ req: Request, userID: UUID) async throws -> Meal {
        guard let mealID = req.parameters.get("mealID", as: UUID.self) else {
            throw Abort(.badRequest, reason: "Identifiant de repas invalide.")
        }
        guard let meal = try await Meal.query(on: req.db)
            .filter(\.$id == mealID)
            .filter(\.$user.$id == userID)
            .first() else {
            throw Abort(.notFound, reason: "Repas introuvable.")
        }
        return meal
    }

    // Repas avec ses aliments chargés
    private func loadMeal(_ mealID: UUID, on db: any Database) async throws -> MealDTO {
        let query = Meal.query(on: db)
            .filter(\.$id == mealID)
            .with(\.$mealFoods) { mealFood in
                mealFood.with(\.$food)
            }

        guard let meal = try await query.first() else {
            throw Abort(.notFound, reason: "Repas introuvable.")
        }
        return try meal.toDTO()
    }

    // MARK: - Routes

    @Sendable
    func index(req: Request) async throws -> [MealDTO] {
        let payload = try req.auth.require(UserPayload.self)

        var query = Meal.query(on: req.db)
            .filter(\.$user.$id == payload.id)

        if let dateString = req.query[String.self, at: "date"] {
            guard let day = parseDay(dateString),
                  let nextDay = Self.utc.date(byAdding: .day, value: 1, to: day) else {
                throw Abort(.badRequest, reason: "Date invalide (format attendu : AAAA-MM-JJ).")
            }
            query = query
                .filter(\.$date >= day)
                .filter(\.$date < nextDay)
        }

        let meals = try await query
            .with(\.$mealFoods) { mealFood in
                mealFood.with(\.$food)
            }
            .sort(\.$date, .descending)
            .all()

        return try meals.map { try $0.toDTO() }
    }

    @Sendable
    func show(req: Request) async throws -> MealDTO {
        let payload = try req.auth.require(UserPayload.self)
        let meal = try await findMeal(req, userID: payload.id)
        return try await loadMeal(try meal.requireID(), on: req.db)
    }

    @Sendable
    func create(req: Request) async throws -> Response {
        try CreateMealDTO.validate(content: req)
        let dto = try req.content.decode(CreateMealDTO.self)
        let payload = try req.auth.require(UserPayload.self)

        let totals = try await computeTotals(dto.items, userID: payload.id, on: req.db)

        let meal = Meal(
            type: dto.type,
            date: startOfDay(dto.date),
            totalCalories: totals.calories,
            totalProtein: totals.protein,
            totalCarbs: totals.carbs,
            totalFat: totals.fat,
            userID: payload.id
        )
        let items = dto.items

        try await req.db.transaction { db in
            try await meal.save(on: db)
            let mealID = try meal.requireID()
            for item in items {
                try await MealFood(
                    mealID: mealID,
                    foodID: item.foodID,
                    quantity: item.quantity,
                    unit: item.unit ?? .gram
                ).save(on: db)
            }
        }

        let res = Response(status: .created)
        try res.content.encode(try await loadMeal(try meal.requireID(), on: req.db))
        return res
    }

    @Sendable
    func update(req: Request) async throws -> MealDTO {
        try UpdateMealDTO.validate(content: req)
        let dto = try req.content.decode(UpdateMealDTO.self)
        let payload = try req.auth.require(UserPayload.self)

        let meal = try await findMeal(req, userID: payload.id)
        let mealID = try meal.requireID()

        if let type = dto.type { meal.type = type }
        if let date = dto.date { meal.date = startOfDay(date) }

        var newItems: [MealItemRequestDTO]? = nil
        if let items = dto.items {
            let totals = try await computeTotals(items, userID: payload.id, on: req.db)
            meal.totalCalories = totals.calories
            meal.totalProtein = totals.protein
            meal.totalCarbs = totals.carbs
            meal.totalFat = totals.fat
            newItems = items
        }
        let itemsToSave = newItems

        try await req.db.transaction { db in
            try await meal.save(on: db)
            if let itemsToSave {
                try await MealFood.query(on: db)
                    .filter(\.$meal.$id == mealID)
                    .delete()
                for item in itemsToSave {
                    try await MealFood(
                        mealID: mealID,
                        foodID: item.foodID,
                        quantity: item.quantity,
                        unit: item.unit ?? .gram
                    ).save(on: db)
                }
            }
        }

        return try await loadMeal(mealID, on: req.db)
    }

    @Sendable
    func delete(req: Request) async throws -> HTTPStatus {
        let payload = try req.auth.require(UserPayload.self)
        let meal = try await findMeal(req, userID: payload.id)
        let mealID = try meal.requireID()

        try await req.db.transaction { db in
            try await MealFood.query(on: db)
                .filter(\.$meal.$id == mealID)
                .delete()
            try await meal.delete(on: db)
        }
        return .noContent
    }
}
