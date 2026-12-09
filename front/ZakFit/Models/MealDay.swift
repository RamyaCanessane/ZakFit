//
//  MealDay.swift
//  ZakFit
//
//  Created by Canessane Ramya on 09/12/2026.
//

import Foundation

enum MealDay {
    static func queryString(for date: Date) -> String {
        let parts = Calendar.current.dateComponents([.year, .month, .day], from: date)
        return String(format: "%04d-%02d-%02d", parts.year ?? 0, parts.month ?? 0, parts.day ?? 0)
    }

    static func utcMidnight(for date: Date) -> Date {
        let parts = Calendar.current.dateComponents([.year, .month, .day], from: date)
        var utc = Calendar(identifier: .gregorian)
        utc.timeZone = TimeZone(identifier: "UTC") ?? .gmt
        return utc.date(from: parts) ?? date
    }
}
