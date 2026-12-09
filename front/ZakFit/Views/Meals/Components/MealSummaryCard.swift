//
//  MealSummaryCard.swift
//  ZakFit
//
//  Created by Canessane Ramya on 09/12/2026.
//

import SwiftUI

struct MealSummaryCard: View {
    let calories: Double
    let calorieGoal: Int?
    let protein: Double
    let proteinGoal: Int?
    let carbs: Double
    let carbsGoal: Int?
    let fat: Double
    let fatGoal: Int?

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .firstTextBaseline, spacing: 4) {
                Text(Display.integer(calories))
                    .font(.system(size: 15, weight: .semibold))
                if let calorieGoal {
                    Text("/ \(Display.integer(Double(calorieGoal))) kcal")
                        .font(.system(size: 13, weight: .regular))
                        .foregroundStyle(.textGray)
                } else {
                    Text("kcal")
                        .font(.system(size: 11))
                        .foregroundStyle(.textGray)
                }
            }

            if let calorieGoal, calorieGoal > 0 {
                ProgressBar(ratio: calories / Double(calorieGoal))
            }

            VStack(spacing: 8) {
                macroRow("Protéines", value: protein, goal: proteinGoal, color: .mainOrange)
                macroRow("Glucides", value: carbs, goal: carbsGoal, color: .graphGray)
                macroRow("Lipides", value: fat, goal: fatGoal, color: .graphPeach)
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(RoundedRectangle(cornerRadius: 22).fill(.white).stroke(.borderGray))
    }

    private func macroRow(_ title: String, value: Double, goal: Int?, color: Color) -> some View {
        HStack(spacing: 8) {
            Circle().fill(color).frame(width: 6, height: 6)
            Text(title)
                .font(.system(size: 13, weight: .regular))
                .foregroundStyle(.textGray)
            Spacer()
            Text(goal.map { "\(Display.integer(value)) / \($0) g" } ?? "\(Display.integer(value)) g")
                .font(.system(size: 13, weight: .semibold))
        }
    }
}

private struct ProgressBar: View {
    let ratio: Double

    var body: some View {
        GeometryReader { proxy in
            ZStack(alignment: .leading) {
                Capsule().fill(Color.iconBg)
                Capsule()
                    .fill(Color.mainOrange)
                    .frame(width: proxy.size.width * min(max(ratio, 0), 1))
            }
        }
        .frame(height: 7)                                            
    }
}

#Preview {
    MealSummaryCard(calories: 1450, calorieGoal: 2000,
                    protein: 112, proteinGoal: 150,
                    carbs: 158, carbsGoal: 230,
                    fat: 46, fatGoal: 65)
        .padding()
        .background(Color.bg)
}

