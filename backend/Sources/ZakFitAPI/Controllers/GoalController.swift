//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 03/12/2026.
//

import Foundation
import Fluent
import Vapor

struct GoalController: RouteCollection {
    func boot(routes: any RoutesBuilder) throws {
        let goals = routes
            .grouped("goals")
            .grouped(JWTMiddleware())

        goals.post(use: create)               // POST /goals
        goals.get("current", use: current)    // GET /goals/current
        goals.put("current", use: update)     // PUT /goals/current
    }
    
    // Objectif le plus récent de l'utilisateur
    private func latestGoal(for userID: UUID, on db: any Database) async throws -> Goal? {
        try await Goal.query(on: db)
            .filter(\.$user.$id == userID)
            .sort(\.$createdAt, .descending)
            .first()
    }

    @Sendable
    func create(req: Request) async throws -> Response {
        try GoalRequestDTO.validate(content: req)
        let dto = try req.content.decode(GoalRequestDTO.self)
        let payload = try req.auth.require(UserPayload.self)

        if try await latestGoal(for: payload.id, on: req.db) != nil {
            throw Abort(.conflict, reason: "Vous avez déjà défini vos objectifs.")
        }

        let goal = Goal(
            dailyCalories: dto.dailyCalories,
            dailyProtein: dto.dailyProtein,
            dailyCarbs: dto.dailyCarbs,
            dailyFat: dto.dailyFat,
            weeklyWorkouts: dto.weeklyWorkouts,
            weeklyMinutes: dto.weeklyMinutes,
            dailyBurnedCalories: dto.dailyBurnedCalories,
            userID: payload.id
        )

        try await goal.save(on: req.db)
        let res = Response(status: .created)
        try res.content.encode(try goal.toDTO())
        return res
    }

    @Sendable
    func current(req: Request) async throws -> GoalDTO {
        let payload = try req.auth.require(UserPayload.self)

        guard let goal = try await latestGoal(for: payload.id, on: req.db) else {
            throw Abort(.notFound, reason: "Aucun objectif défini.")
        }
        return try goal.toDTO()
    }

    @Sendable
    func update(req: Request) async throws -> GoalDTO {
        try GoalRequestDTO.validate(content: req)
        let dto = try req.content.decode(GoalRequestDTO.self)
        let payload = try req.auth.require(UserPayload.self)

        guard let goal = try await latestGoal(for: payload.id, on: req.db) else {
            throw Abort(.notFound, reason: "Aucun objectif défini.")
        }

        if let value = dto.dailyCalories { goal.dailyCalories = value }
        if let value = dto.dailyProtein { goal.dailyProtein = value }
        if let value = dto.dailyCarbs { goal.dailyCarbs = value }
        if let value = dto.dailyFat { goal.dailyFat = value }
        if let value = dto.weeklyWorkouts { goal.weeklyWorkouts = value }
        if let value = dto.weeklyMinutes { goal.weeklyMinutes = value }
        if let value = dto.dailyBurnedCalories { goal.dailyBurnedCalories = value }

        try await goal.save(on: req.db)
        return try goal.toDTO()
    }
}
