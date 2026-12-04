//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 02/12/2026.
//

import Foundation
import Fluent
import Vapor

struct FoodController: RouteCollection {
    func boot(routes: any RoutesBuilder) throws {
        let foods = routes
            .grouped("foods")
            .grouped(JWTMiddleware())

        foods.get(use: index)                 // GET /foods?search=...
        foods.post(use: create)               // POST /foods
        foods.put(":foodID", use: update)     // PUT /foods/:foodID
        foods.delete(":foodID", use: delete)  // DELETE /foods/:foodID
    }

    @Sendable
    func index(req: Request) async throws -> [FoodDTO] {
        let payload = try req.auth.require(UserPayload.self)
        let search = req.query[String.self, at: "search"]

        var query = Food.query(on: req.db).group(.or) { group in
            group.filter(\.$isCustom == false)
            group.filter(\.$createdByUser.$id == payload.id)
        }

        if let search, !search.isEmpty {
            query = query.filter(\.$name, .custom("LIKE"), "%\(search)%")
        }

        let foods = try await query.all()
        return try foods.map { try $0.toDTO() }
    }

    @Sendable
    func create(req: Request) async throws -> Response {
        try CreateFoodDTO.validate(content: req)
        let dto = try req.content.decode(CreateFoodDTO.self)
        let payload = try req.auth.require(UserPayload.self)

        let food = Food(
            name: dto.name,
            caloriesPer100g: dto.caloriesPer100g,
            proteinPer100g: dto.proteinPer100g,
            carbsPer100g: dto.carbsPer100g,
            fatPer100g: dto.fatPer100g,
            unitWeight: dto.unitWeight,
            isCustom: true,
            createdByUserID: payload.id
        )

        try await food.save(on: req.db)
        let res = Response(status: .created)
        try res.content.encode(try food.toDTO())
        return res
    }

    @Sendable
    func update(req: Request) async throws -> FoodDTO {
        try UpdateFoodDTO.validate(content: req)
        let dto = try req.content.decode(UpdateFoodDTO.self)
        let payload = try req.auth.require(UserPayload.self)

        guard let foodID = req.parameters.get("foodID", as: UUID.self) else {
            throw Abort(.badRequest, reason: "Identifiant d'aliment invalide.")
        }

        guard let food = try await Food.find(foodID, on: req.db) else {
            throw Abort(.notFound, reason: "Aliment introuvable.")
        }

        guard food.isCustom, food.$createdByUser.id == payload.id else {
            throw Abort(.forbidden, reason: "Vous ne pouvez modifier que vos propres aliments personnalisés.")
        }

        if let name = dto.name {
            food.name = name
        }
        if let calories = dto.caloriesPer100g {
            food.caloriesPer100g = calories
        }
        if let protein = dto.proteinPer100g {
            food.proteinPer100g = protein
        }
        if let carbs = dto.carbsPer100g {
            food.carbsPer100g = carbs
        }
        if let fat = dto.fatPer100g {
            food.fatPer100g = fat
        }
        if let unitWeight = dto.unitWeight {
            food.unitWeight = unitWeight
        }

        try await food.save(on: req.db)
        return try food.toDTO()
    }

    @Sendable
    func delete(req: Request) async throws -> HTTPStatus {
        let payload = try req.auth.require(UserPayload.self)

        guard let foodID = req.parameters.get("foodID", as: UUID.self) else {
            throw Abort(.badRequest, reason: "Identifiant d'aliment invalide.")
        }

        guard let food = try await Food.find(foodID, on: req.db) else {
            throw Abort(.notFound, reason: "Aliment introuvable.")
        }

        guard food.isCustom, food.$createdByUser.id == payload.id else {
            throw Abort(.forbidden, reason: "Vous ne pouvez supprimer que vos propres aliments personnalisés.")
        }

        let usageCount = try await MealFood.query(on: req.db)
            .filter(\.$food.$id == foodID)
            .count()

        guard usageCount == 0 else {
            throw Abort(.conflict, reason: "Cet aliment est utilisé dans un repas et ne peut pas être supprimé.")
        }

        try await food.delete(on: req.db)
        return .noContent
    }
}
