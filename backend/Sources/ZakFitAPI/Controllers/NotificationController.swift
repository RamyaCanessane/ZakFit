//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 05/12/2026.
//

import Foundation
import Fluent
import Vapor

struct NotificationController: RouteCollection {
    func boot(routes: any RoutesBuilder) throws {
        let notifications = routes
            .grouped("notifications")
            .grouped(JWTMiddleware())

        notifications.get(use: index)                                   // GET /notifications?isRead=
        notifications.post("generate", use: generate)                   // POST /notifications/generate
        notifications.put(":notificationID", "read", use: markAsRead)   // PUT /notifications/:id/read
    }

    // MARK: - Helpers

    private static var utc: Calendar {
        var calendar = Calendar(identifier: .iso8601)
        calendar.timeZone = TimeZone(identifier: "UTC")!
        return calendar
    }

    // Crée la notification si l'utilisateur n'en a pas déjà une de ce type depuis `since`
    private func createIfMissing(
        type: NotificationType,
        message: String,
        userID: UUID,
        since: Date,
        now: Date,
        on db: any Database
    ) async throws -> Notification? {
        let existing = try await Notification.query(on: db)
            .filter(\.$user.$id == userID)
            .filter(\.$type == type)
            .filter(\.$scheduledAt >= since)
            .first()

        if existing != nil {
            return nil
        }

        let notification = Notification(
            type: type,
            message: message,
            scheduledAt: now,
            userID: userID
        )
        try await notification.save(on: db)
        return notification
    }

    // MARK: - Routes

    @Sendable
    func index(req: Request) async throws -> [NotificationDTO] {
        let payload = try req.auth.require(UserPayload.self)

        var query = Notification.query(on: req.db)
            .filter(\.$user.$id == payload.id)
            .filter(\.$scheduledAt <= Date())

        if let isRead = req.query[Bool.self, at: "isRead"] {
            query = query.filter(\.$isRead == isRead)
        }

        let notifications = try await query
            .sort(\.$scheduledAt, .descending)
            .all()

        return try notifications.map { try $0.toDTO() }
    }

    @Sendable
    func markAsRead(req: Request) async throws -> NotificationDTO {
        let payload = try req.auth.require(UserPayload.self)

        guard let notificationID = req.parameters.get("notificationID", as: UUID.self) else {
            throw Abort(.badRequest, reason: "Identifiant de notification invalide.")
        }

        guard let notification = try await Notification.query(on: req.db)
            .filter(\.$id == notificationID)
            .filter(\.$user.$id == payload.id)
            .first() else {
            throw Abort(.notFound, reason: "Notification introuvable.")
        }

        notification.isRead = true
        try await notification.save(on: req.db)
        return try notification.toDTO()
    }

    @Sendable
    func generate(req: Request) async throws -> [NotificationDTO] {
        let payload = try req.auth.require(UserPayload.self)
        let userID = payload.id
        let now = Date()
        let calendar = Self.utc
        let startOfToday = calendar.startOfDay(for: now)

        // Sans objectifs, rien à générer
        guard let goal = try await Goal.query(on: req.db)
            .filter(\.$user.$id == userID)
            .sort(\.$createdAt, .descending)
            .first() else {
            return []
        }

        var created: [Notification] = []

        // 1. Rappel d'entraînement : objectif hebdomadaire d'activité atteint à 80 % ou plus
        if let weeklyMinutes = goal.weeklyMinutes, weeklyMinutes > 0,
           let week = calendar.dateInterval(of: .weekOfYear, for: now) {
            let activities = try await Activity.query(on: req.db)
                .filter(\.$user.$id == userID)
                .filter(\.$date >= week.start)
                .filter(\.$date < week.end)
                .all()

            let doneMinutes = activities.reduce(0) { $0 + $1.duration }
            let percent = doneMinutes * 100 / weeklyMinutes

            if percent >= 80 && percent < 100 {
                let message = "N'oubliez pas votre séance aujourd'hui ! Vous êtes à \(percent) % de votre objectif hebdomadaire d'activité."
                if let notification = try await createIfMissing(
                    type: .workoutReminder,
                    message: message,
                    userID: userID,
                    since: startOfToday,
                    now: now,
                    on: req.db
                ) {
                    created.append(notification)
                }
            }
        }

        // 2. Message motivant : objectif calorique du jour atteint à 90 % ou plus
        if let dailyCalories = goal.dailyCalories, dailyCalories > 0,
           let tomorrow = calendar.date(byAdding: .day, value: 1, to: startOfToday) {
            let meals = try await Meal.query(on: req.db)
                .filter(\.$user.$id == userID)
                .filter(\.$date >= startOfToday)
                .filter(\.$date < tomorrow)
                .all()

            let consumed = meals.reduce(0.0) { $0 + $1.totalCalories }
            let percent = Int(consumed * 100 / Double(dailyCalories))

            if percent >= 90 && percent <= 100 {
                let message = "Bravo ! Vous avez atteint \(percent) % de votre objectif calorique du jour !"
                if let notification = try await createIfMissing(
                    type: .motivation,
                    message: message,
                    userID: userID,
                    since: startOfToday,
                    now: now,
                    on: req.db
                ) {
                    created.append(notification)
                }
            }
        }

        return try created.map { try $0.toDTO() }
    }
}
