//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 06/12/2026.
//

import Foundation
import Fluent
import SQLKit
import Vapor

struct DashboardController: RouteCollection {
    func boot(routes: any RoutesBuilder) throws {
        let dashboard = routes
            .grouped("dashboard")
            .grouped(JWTMiddleware())

        dashboard.get(use: show)    // GET /dashboard?date=AAAA-MM-JJ
    }

    // MARK: - Lignes renvoyées par les requêtes SQL

    private struct MealDayRow: Decodable {
        let day: String
        let calories: Double
        let protein: Double
        let carbs: Double
        let fat: Double
    }

    private struct ActivityDayRow: Decodable {
        let day: String
        let minutes: Int
        let calories: Int
        let sessions: Int
    }

    private struct TypeRow: Decodable {
        let type: String
        let sessions: Int
    }

    // MARK: - Helpers

    private static var utc: Calendar {
        var calendar = Calendar(identifier: .iso8601)   // semaine du lundi au dimanche
        calendar.timeZone = TimeZone(identifier: "UTC")!
        return calendar
    }

    private static var dayFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.calendar = utc
        formatter.timeZone = TimeZone(identifier: "UTC")
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter
    }

    private func percent(_ done: Double, _ goal: Int?) -> Int? {
        guard let goal, goal > 0 else { return nil }
        return Int((done * 100 / Double(goal)).rounded())
    }

    private func round2(_ value: Double) -> Double {
        (value * 100).rounded() / 100
    }

    // MARK: - Route

    @Sendable
    func show(req: Request) async throws -> DashboardDTO {
        let payload = try req.auth.require(UserPayload.self)
        let userID = payload.id
        let calendar = Self.utc
        let formatter = Self.dayFormatter

        // Jour demandé (aujourd'hui par défaut)
        let day: Date
        if let dateString = req.query[String.self, at: "date"] {
            guard let parsed = formatter.date(from: dateString) else {
                throw Abort(.badRequest, reason: "Date invalide (format attendu : AAAA-MM-JJ).")
            }
            day = parsed
        } else {
            day = calendar.startOfDay(for: Date())
        }

        // Semaine du lundi au dimanche
        guard let week = calendar.dateInterval(of: .weekOfYear, for: day) else {
            throw Abort(.internalServerError, reason: "Impossible de calculer la semaine.")
        }
        let weekStart = week.start
        let weekEndExclusive = week.end

        guard let sql = req.db as? any SQLDatabase else {
            throw Abort(.internalServerError, reason: "Base de données SQL indisponible.")
        }

        // 1. Repas par jour (SQL en dur)
        let mealRows = try await sql.raw("""
            SELECT DATE_FORMAT(date_meal, '%Y-%m-%d') AS day,
                   SUM(totalCalories_meal) * 1.0e0 AS calories,
                   SUM(totalProtein_meal) * 1.0e0 AS protein,
                   SUM(totalCarbs_meal) * 1.0e0 AS carbs,
                   SUM(totalFat_meal) * 1.0e0 AS fat
            FROM meals
            WHERE user_id_meal = \(bind: userID)
              AND date_meal >= \(bind: weekStart)
              AND date_meal < \(bind: weekEndExclusive)
            GROUP BY date_meal
            """).all(decoding: MealDayRow.self)

        // 2. Activités par jour (SQL en dur)
        let activityRows = try await sql.raw("""
            SELECT DATE_FORMAT(date_activity, '%Y-%m-%d') AS day,
                   CAST(SUM(duration_activity) AS SIGNED) AS minutes,
                   CAST(COALESCE(SUM(caloriesBurned_activity), 0) AS SIGNED) AS calories,
                   COUNT(*) AS sessions
            FROM activities
            WHERE user_id_activity = \(bind: userID)
              AND date_activity >= \(bind: weekStart)
              AND date_activity < \(bind: weekEndExclusive)
            GROUP BY date_activity
            """).all(decoding: ActivityDayRow.self)

        // 3. Séances par type d'activité (SQL en dur)
        let typeRows = try await sql.raw("""
            SELECT type_activity AS type, COUNT(*) AS sessions
            FROM activities
            WHERE user_id_activity = \(bind: userID)
              AND date_activity >= \(bind: weekStart)
              AND date_activity < \(bind: weekEndExclusive)
            GROUP BY type_activity
            """).all(decoding: TypeRow.self)

        let mealsByDay = Dictionary(uniqueKeysWithValues: mealRows.map { ($0.day, $0) })
        let activitiesByDay = Dictionary(uniqueKeysWithValues: activityRows.map { ($0.day, $0) })

        // Les 7 jours de la semaine (les jours sans données valent 0)
        var weekDays: [DashboardDayDTO] = []
        for offset in 0..<7 {
            guard let date = calendar.date(byAdding: .day, value: offset, to: weekStart) else { continue }
            let key = formatter.string(from: date)
            let meal = mealsByDay[key]
            let activity = activitiesByDay[key]

            weekDays.append(DashboardDayDTO(
                date: key,
                consumed: MacroTotalsDTO(
                    calories: round2(meal?.calories ?? 0),
                    protein: round2(meal?.protein ?? 0),
                    carbs: round2(meal?.carbs ?? 0),
                    fat: round2(meal?.fat ?? 0)
                ),
                caloriesBurned: activity?.calories ?? 0,
                activityMinutes: activity?.minutes ?? 0,
                sessions: activity?.sessions ?? 0
            ))
        }

        let dayKey = formatter.string(from: day)
        let today = weekDays.first { $0.date == dayKey }
            ?? DashboardDayDTO(
                date: dayKey,
                consumed: MacroTotalsDTO(calories: 0, protein: 0, carbs: 0, fat: 0),
                caloriesBurned: 0,
                activityMinutes: 0,
                sessions: 0
            )

        // Totaux de la semaine
        let weekTotals = DashboardDayDTO(
            date: formatter.string(from: weekStart),
            consumed: MacroTotalsDTO(
                calories: round2(weekDays.reduce(0) { $0 + $1.consumed.calories }),
                protein: round2(weekDays.reduce(0) { $0 + $1.consumed.protein }),
                carbs: round2(weekDays.reduce(0) { $0 + $1.consumed.carbs }),
                fat: round2(weekDays.reduce(0) { $0 + $1.consumed.fat })
            ),
            caloriesBurned: weekDays.reduce(0) { $0 + $1.caloriesBurned },
            activityMinutes: weekDays.reduce(0) { $0 + $1.activityMinutes },
            sessions: weekDays.reduce(0) { $0 + $1.sessions }
        )

        let sessionsByType: [SessionsByTypeDTO] = typeRows.compactMap { row in
            guard let type = ActivityType(rawValue: row.type) else { return nil }
            return SessionsByTypeDTO(type: type, sessions: row.sessions)
        }

        // Objectifs actuels (Fluent) et progression
        let goal = try await Goal.query(on: req.db)
            .filter(\.$user.$id == userID)
            .sort(\.$createdAt, .descending)
            .first()

        let progress = DashboardProgressDTO(
            caloriesPercent: percent(today.consumed.calories, goal?.dailyCalories),
            proteinPercent: percent(today.consumed.protein, goal?.dailyProtein),
            carbsPercent: percent(today.consumed.carbs, goal?.dailyCarbs),
            fatPercent: percent(today.consumed.fat, goal?.dailyFat),
            burnedCaloriesPercent: percent(Double(today.caloriesBurned), goal?.dailyBurnedCalories),
            weeklyMinutesPercent: percent(Double(weekTotals.activityMinutes), goal?.weeklyMinutes),
            weeklyWorkoutsPercent: percent(Double(weekTotals.sessions), goal?.weeklyWorkouts)
        )

        let lastDay = calendar.date(byAdding: .day, value: 6, to: weekStart) ?? weekStart

        return DashboardDTO(
            date: dayKey,
            weekStart: formatter.string(from: weekStart),
            weekEnd: formatter.string(from: lastDay),
            today: today,
            week: weekDays,
            weekTotals: weekTotals,
            sessionsByType: sessionsByType,
            goals: try goal?.toDTO(),
            progress: progress
        )
    }
}
