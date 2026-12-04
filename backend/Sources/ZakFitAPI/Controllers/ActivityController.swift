//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 04/12/2026.
//

import Foundation
import Fluent
import Vapor

struct ActivityController: RouteCollection {
    func boot(routes: any RoutesBuilder) throws {
        let activities = routes
            .grouped("activities")
            .grouped(JWTMiddleware())

        activities.get(use: index)                      // GET /activities?date=AAAA-MM-JJ
        activities.post(use: create)                    // POST /activities
        activities.get(":activityID", use: show)        // GET /activities/:activityID
    }

    // MARK: - Helpers

    private static var utc: Calendar {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(identifier: "UTC")!
        return calendar
    }

    private func startOfDay(_ date: Date) -> Date {
        Self.utc.startOfDay(for: date)
    }

    // Date au jour près, inférieure ou égale à aujourd'hui
    private func validatedDay(_ date: Date) throws -> Date {
        let day = startOfDay(date)
        guard day <= startOfDay(Date()) else {
            throw Abort(.badRequest, reason: "La date de la séance ne peut pas être dans le futur.")
        }
        return day
    }

    private func parseDay(_ string: String) -> Date? {
        let formatter = DateFormatter()
        formatter.calendar = Self.utc
        formatter.timeZone = TimeZone(identifier: "UTC")
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.date(from: string)
    }

    // Estimation : MET x poids (kg) x durée (h), 70 kg si le poids est inconnu
    private func estimateCalories(type: ActivityType, duration: Int, userID: UUID, on db: any Database) async throws -> Int {
        let met: Double
        switch type {
        case .cardio: met = 7.0
        case .strength: met = 5.0
        case .yoga: met = 2.5
        case .walking: met = 3.5
        }

        let user = try await User.find(userID, on: db)
        let weight = user?.weight ?? 70.0
        return Int((met * weight * Double(duration) / 60.0).rounded())
    }

    // Séance de l'utilisateur uniquement
    private func findActivity(_ req: Request, userID: UUID) async throws -> Activity {
        guard let activityID = req.parameters.get("activityID", as: UUID.self) else {
            throw Abort(.badRequest, reason: "Identifiant de séance invalide.")
        }
        guard let activity = try await Activity.query(on: req.db)
            .filter(\.$id == activityID)
            .filter(\.$user.$id == userID)
            .first() else {
            throw Abort(.notFound, reason: "Séance introuvable.")
        }
        return activity
    }

    // MARK: - Routes

    @Sendable
    func index(req: Request) async throws -> [ActivityDTO] {
        let payload = try req.auth.require(UserPayload.self)

        var query = Activity.query(on: req.db)
            .filter(\.$user.$id == payload.id)

        // Filtre par type
        if let typeString = req.query[String.self, at: "type"] {
            guard let type = ActivityType(rawValue: typeString) else {
                throw Abort(.badRequest, reason: "Type d'activité invalide.")
            }
            query = query.filter(\.$type == type)
        }

        // Filtre par durée minimale
        if let minDuration = req.query[Int.self, at: "minDuration"] {
            query = query.filter(\.$duration >= minDuration)
        }

        // Filtre par période (bornes incluses)
        if let fromString = req.query[String.self, at: "from"] {
            guard let from = parseDay(fromString) else {
                throw Abort(.badRequest, reason: "Date 'from' invalide (format attendu : AAAA-MM-JJ).")
            }
            query = query.filter(\.$date >= from)
        }
        if let toString = req.query[String.self, at: "to"] {
            guard let to = parseDay(toString),
                  let nextDay = Self.utc.date(byAdding: .day, value: 1, to: to) else {
                throw Abort(.badRequest, reason: "Date 'to' invalide (format attendu : AAAA-MM-JJ).")
            }
            query = query.filter(\.$date < nextDay)
        }

        // Tri
        let order = req.query[String.self, at: "order"] ?? "desc"
        guard order == "asc" || order == "desc" else {
            throw Abort(.badRequest, reason: "Ordre invalide (autorisés : asc, desc).")
        }
        let direction: DatabaseQuery.Sort.Direction = order == "asc" ? .ascending : .descending

        switch req.query[String.self, at: "sort"] ?? "date" {
        case "date":
            query = query.sort(\.$date, direction)
        case "type":
            query = query.sort(\.$type, direction).sort(\.$date, .descending)
        case "duration":
            query = query.sort(\.$duration, direction).sort(\.$date, .descending)
        default:
            throw Abort(.badRequest, reason: "Tri invalide (autorisés : date, type, duration).")
        }

        let activities = try await query.all()
        return try activities.map { try $0.toDTO() }
    }

    @Sendable
    func show(req: Request) async throws -> ActivityDTO {
        let payload = try req.auth.require(UserPayload.self)
        let activity = try await findActivity(req, userID: payload.id)
        return try activity.toDTO()
    }

    @Sendable
    func create(req: Request) async throws -> Response {
        try CreateActivityDTO.validate(content: req)
        let dto = try req.content.decode(CreateActivityDTO.self)
        let payload = try req.auth.require(UserPayload.self)

        let day = try validatedDay(dto.date)

        let calories: Int
        if let provided = dto.caloriesBurned {
            calories = provided
        } else {
            calories = try await estimateCalories(
                type: dto.type,
                duration: dto.duration,
                userID: payload.id,
                on: req.db
            )
        }

        let activity = Activity(
            type: dto.type,
            date: day,
            duration: dto.duration,
            caloriesBurned: calories,
            userID: payload.id
        )

        try await activity.save(on: req.db)
        let res = Response(status: .created)
        try res.content.encode(try activity.toDTO())
        return res
    }
}
