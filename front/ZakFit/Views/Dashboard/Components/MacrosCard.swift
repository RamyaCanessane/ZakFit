//
//  MacrosCard.swift
//  ZakFit
//
//  Created by Canessane Ramya on 10/12/2026.
//

import SwiftUI

struct MacrosCard: View {
    let protein: Double
    let proteinGoal: Int?
    let carbs: Double
    let carbsGoal: Int?
    let fat: Double
    let fatGoal: Int?
    let calories: Double

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            DashboardCardHeader(eyebrow: "Répartition", title: "Macros")

            DonutChart(
                slices: [DonutSlice(label: "Protéines", value: protein, color: .mainOrange),
                         DonutSlice(label: "Glucides", value: carbs, color: .graphGray),
                         DonutSlice(label: "Lipides", value: fat, color: .graphPeach)],
                centerValue: Display.integer(calories),
                centerCaption: "kcal")
                .frame(maxWidth: .infinity)

            VStack(spacing: 6) {
                LegendRow(color: .mainOrange, title: "Protéines", value: text(protein, proteinGoal))
                LegendRow(color: .graphGray, title: "Glucides", value: text(carbs, carbsGoal))
                LegendRow(color: .graphPeach, title: "Lipides", value: text(fat, fatGoal))
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(RoundedRectangle(cornerRadius: 22).fill(.white).stroke(.borderGray)) 
    }

    private func text(_ value: Double, _ goal: Int?) -> String {
        goal.map { "\(Display.integer(value)) / \($0) g" } ?? "\(Display.integer(value)) g"
    }
}

#Preview {
    MacrosCard(protein: 95, proteinGoal: 150, carbs: 158, carbsGoal: 230,
               fat: 46, fatGoal: 65, calories: 1450)
        .frame(width: 180)
        .padding()
        .background(Color.bg)
}
