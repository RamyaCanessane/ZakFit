//
//  DashboardViewModel.swift
//  ZakFit
//
//  Created by Canessane Ramya on 10/12/2026.
//

import Foundation

struct WeekChartPoint: Identifiable {
    let day: String      // "0" (lundi) à "6" (dimanche)
    let series: String   // "Consommées" ou "Brûlées"
    let value: Double

    var id: String { day + series }
}

@Observable
final class DashboardViewModel {
    var errorMessage: String?
    private(set) var dashboard: Dashboard?
    private(set) var isLoading = false

    private let service = DashboardService()

    func load() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }
        do {
            dashboard = try await service.fetchDashboard(date: .now)
        } catch {
            if Task.isCancelled { return }
            errorMessage = error.localizedDescription
        }
    }

    // MARK: - Calories du jour

    var consumedCalories: Double { dashboard?.today.consumed.calories ?? 0 }
    var calorieGoal: Int? { dashboard?.goals?.dailyCalories }

    /// Calculé côté app : objectif − consommées, jamais négatif.
    var remainingCalories: Double {
        guard let goal = calorieGoal else { return 0 }
        return max(Double(goal) - consumedCalories, 0)
    }

    // MARK: - Macros du jour

    var protein: Double { dashboard?.today.consumed.protein ?? 0 }
    var carbs: Double { dashboard?.today.consumed.carbs ?? 0 }
    var fat: Double { dashboard?.today.consumed.fat ?? 0 }
    var proteinGoal: Int? { dashboard?.goals?.dailyProtein }
    var carbsGoal: Int? { dashboard?.goals?.dailyCarbs }
    var fatGoal: Int? { dashboard?.goals?.dailyFat }

    // MARK: - Activités du jour

    var activityMinutes: Int { dashboard?.today.activityMinutes ?? 0 }
    var burnedCalories: Int { Int(dashboard?.today.caloriesBurned ?? 0) }
    var sessions: Int { dashboard?.today.sessions ?? 0 }

    // MARK: - Semaine

    var weekPoints: [WeekChartPoint] {
        guard let week = dashboard?.week else { return [] }
        return week.enumerated().flatMap { index, day in
            [WeekChartPoint(day: String(index), series: "Consommées", value: day.consumed.calories),
             WeekChartPoint(day: String(index), series: "Brûlées", value: Double(day.caloriesBurned ?? 0))]
        }
    }
}
