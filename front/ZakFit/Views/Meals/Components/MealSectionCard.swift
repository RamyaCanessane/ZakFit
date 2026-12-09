//
//  MealSectionCard.swift
//  ZakFit
//
//  Created by Canessane Ramya on 09/12/2026.
//

import SwiftUI

struct MealSectionCard: View {
    let section: MealSection
    let calories: (MealItem) -> Double

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 10) {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.iconBg)
                    .frame(width: 38, height: 38)
                    .overlay(
                        Image(systemName: section.type.symbolName)
                            .foregroundStyle(Color.mainOrange))

                VStack(alignment: .leading, spacing: 2) {
                    Text(section.type.rawValue)
                        .font(.system(size: 16, weight: .semibold))
                    if !section.items.isEmpty {
                        Text("P \(Display.integer(section.protein)) g · G \(Display.integer(section.carbs)) g · L \(Display.integer(section.fat)) g")
                            .font(.system(size: 11))
                            .foregroundStyle(Color.textGray)
                    }
                }
                Spacer()
                if !section.items.isEmpty {
                    Text("\(Display.integer(section.calories)) kcal")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(Color.mainOrange)
                }
            }

            Divider()

            if section.items.isEmpty {
                HStack(spacing: 8) {
                    Image(systemName: "fork.knife")
                    Text("Aucun aliment ajouté")
                }
                .font(.system(size: 13))
                .foregroundStyle(Color.textGray)
            } else {
                ForEach(Array(section.items.enumerated()), id: \.offset) { _, item in
                    MealItemRow(item: item, calories: calories(item))
                }
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(RoundedRectangle(cornerRadius: 22).fill(.white).stroke(.borderGray))  
    }
}

#Preview {
    let meal = Meal(id: UUID(), type: .breakfast, date: .now,
                    totalCalories: 420, totalProtein: 12, totalCarbs: 45, totalFat: 8,
                    items: [MealItem(foodID: UUID(), name: "Porridge aux fruits",
                                     quantity: 250, unit: .gram)])
    VStack {
        MealSectionCard(section: MealSection(type: .breakfast, meals: [meal])) { _ in 330 }
        MealSectionCard(section: MealSection(type: .snack, meals: [])) { _ in 0 }
    }
    .padding()
    .background(Color.bg)
}
