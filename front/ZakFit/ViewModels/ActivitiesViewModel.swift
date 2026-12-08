//
//  ActivitiesViewModel.swift
//  ZakFit
//
//  Created by Canessane Ramya on 08/12/2026.
//

import Foundation

@Observable
final class ActivitiesViewModel {
    var period: ActivityPeriod = .week
    var selectedType: ActivityType?   // nil = Toutes
    var newestFirst = true
    var errorMessage: String?

    private(set) var activities: [Activity] = []
    private(set) var isLoading = false

    private let service = ActivityService()
    private let frLocale = Locale(identifier: "fr_FR")

    private let calendar: Calendar = {
        var calendar = Calendar(identifier: .iso8601)
        calendar.timeZone = .current
        return calendar
    }()

    func load() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }
        do {
            activities = try await service.fetchActivities()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    var visibleActivities: [Activity] {
        let start = periodStart
        return activities
            .filter { $0.date >= start && (selectedType == nil || $0.type == selectedType) }
            .sorted { newestFirst ? $0.date > $1.date : $0.date < $1.date }
    }

    var groups: [ActivityWeekGroup] {
        let start = periodStart
        let byWeek = Dictionary(grouping: visibleActivities) { weekStart(of: $0.date) }
        return byWeek
            .sorted { newestFirst ? $0.key > $1.key : $0.key < $1.key }
            .map { weekStart, items in
                let days = calendar.dateComponents([.day], from: start, to: weekStart).day ?? 0
                return ActivityWeekGroup(id: weekStart,
                                         number: days / 7 + 1,
                                         dateRange: rangeText(from: weekStart),
                                         activities: items)
            }
    }

    private var periodStart: Date {
        let current = weekStart(of: .now)
        switch period {
        case .week: return current
        case .month: return calendar.date(byAdding: .weekOfYear, value: -3, to: current) ?? current
        }
    }

    private func weekStart(of date: Date) -> Date {
        calendar.dateInterval(of: .weekOfYear, for: date)?.start ?? calendar.startOfDay(for: date)
    }

    // "12–18 mai" ou "28 avr.–4 mai" quand la semaine chevauche deux mois.
    private func rangeText(from start: Date) -> String {
        let end = calendar.date(byAdding: .day, value: 6, to: start) ?? start
        let formatter = DateFormatter()
        formatter.locale = frLocale
        formatter.timeZone = calendar.timeZone
        if calendar.isDate(start, equalTo: end, toGranularity: .month) {
            formatter.dateFormat = "d"
            let first = formatter.string(from: start)
            formatter.dateFormat = "d MMMM"
            return "\(first)–\(formatter.string(from: end))"
        }
        formatter.dateFormat = "d MMM"
        return "\(formatter.string(from: start))–\(formatter.string(from: end))"
    }
}

struct ActivityWeekGroup: Identifiable {
    let id: Date
    let number: Int
    let dateRange: String
    let activities: [Activity]
}
