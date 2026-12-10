//
//  CaloriesCard.swift
//  ZakFit
//
//  Created by Canessane Ramya on 10/12/2026.
//

import SwiftUI

struct CaloriesCard: View {
    let consumed: Double
    let goal: Int?
    let remaining: Double

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            DashboardCardHeader(eyebrow: "Calories", title: "Consommées")

            DonutChart(
                slices: [DonutSlice(label: "Consommées", value: consumed, color: .mainOrange),
                         DonutSlice(label: "Restantes", value: remaining, color: .graphPeach)],
                centerValue: Display.integer(consumed),
                centerCaption: goal.map { "/ \(Display.integer(Double($0))) kcal" } ?? "kcal")
                .frame(maxWidth: .infinity)

            VStack(spacing: 6) {
                LegendRow(color: .mainOrange, title: "Consommées",
                          value: "\(Display.integer(consumed)) kcal")
                if let goal {
                    LegendRow(color: .graphPeach, title: "Restantes",
                              value: "\(Display.integer(remaining)) kcal")
                    LegendRow(color: .graphGray, title: "Objectif",
                              value: "\(Display.integer(Double(goal))) kcal")
                }
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(RoundedRectangle(cornerRadius: 22).fill(.white).stroke(.borderGray))
    }
}

#Preview {
    CaloriesCard(consumed: 1450, goal: 2000, remaining: 550)
        .frame(width: 180)
        .padding()
        .background(Color.bg)
}
