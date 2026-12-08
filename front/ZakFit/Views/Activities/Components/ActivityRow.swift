//
//  ActivityRow.swift
//  ZakFit
//
//  Created by Canessane Ramya on 08/12/2026.
//

import SwiftUI

struct ActivityRow: View {
    let activity: Activity

    var body: some View {
        HStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 12)
                .fill(activity.type.backgroundColor)
                .frame(width: 38, height: 38)
                .overlay(
                    Image(systemName: activity.type.symbolName)
                        .foregroundStyle(activity.type.symbolColor))

            VStack(alignment: .leading, spacing: 2) {
                Text(dateText)
                    .font(.system(size: 11, weight: .regular))
                    .foregroundStyle(Color.textGray)
                Text(activity.type.rawValue)
                    .font(.system(size: 13, weight: .semibold))
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 2) {
                Text("\(activity.duration) min")
                    .font(.system(size: 10, weight: .bold))
                Text(activity.caloriesBurned.map { "\($0) kcal" } ?? "–")
                    .font(.system(size: 9, weight: .regular))
                    .foregroundStyle(Color.textGray)
            }
        }
        .padding(12)
        .background(RoundedRectangle(cornerRadius: 22).fill(.white).stroke(.borderGray))
    }

    private var dateText: String {
        let locale = Locale(identifier: "fr_FR")
        let time = activity.date.formatted(.dateTime.hour().minute().locale(locale))
        if Calendar.current.isDateInToday(activity.date) { return "Aujourd'hui, \(time)" }
        if Calendar.current.isDateInYesterday(activity.date) { return "Hier, \(time)" }
        let day = activity.date.formatted(
            .dateTime.weekday(.wide).day().month(.wide).locale(locale))
        return day.prefix(1).uppercased() + day.dropFirst()
    }
}

#Preview {
    VStack {
        ActivityRow(activity: Activity(id: UUID(), type: .cardio, date: .now,
                                       duration: 32, caloriesBurned: 284))
        ActivityRow(activity: Activity(id: UUID(), type: .yoga,
                                       date: .now.addingTimeInterval(-86400 * 3),
                                       duration: 28, caloriesBurned: nil))
        ActivityRow(activity: Activity(id: UUID(), type: .strength, date: .now,
                                       duration: 32, caloriesBurned: 284))
        ActivityRow(activity: Activity(id: UUID(), type: .walking, date: .now,
                                       duration: 32, caloriesBurned: 284))
    }
    .padding()
    .background(Color.bg)
}
