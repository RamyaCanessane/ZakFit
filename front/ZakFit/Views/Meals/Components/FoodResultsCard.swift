//
//  FoodResultsCard.swift
//  ZakFit
//
//  Created by Canessane Ramya on 10/12/2026.
//

import SwiftUI

struct FoodResultsCard: View {
    let foods: [Food]
    let isAdded: (Food) -> Bool
    let onAdd: (Food) -> Void

    var body: some View {
        VStack(spacing: 0) {
            if foods.isEmpty {
                Text("Aucun aliment trouvé")
                    .font(.system(size: 13))
                    .foregroundStyle(Color.textGray)
                    .padding(14)
            }
            ForEach(foods) { food in
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(food.name)
                            .font(.system(size: 13))
                        Text("\(Display.integer(food.caloriesPer100g)) kcal / 100 g")
                            .font(.system(size: 12))
                            .foregroundStyle(Color.textGray)
                    }
                    Spacer()
                    Button { onAdd(food) } label: {
                        Image(systemName: isAdded(food) ? "checkmark" : "plus")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundStyle(isAdded(food) ? Color.textGray : Color.mainOrange)
                            .frame(width: 28, height: 28)
                            .background(RoundedRectangle(cornerRadius: 9).fill(.iconBg))
                    }
                    .buttonStyle(.plain)
                    .disabled(isAdded(food))
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 10)

                if food.id != foods.last?.id {
                    Divider().padding(.horizontal, 14)
                }
            }
        }
        .background(RoundedRectangle(cornerRadius: 14).fill(.white).stroke(.borderGray))
    }
}

#Preview {
    let poulet = Food(id: UUID(), name: "Poulet, blanc rôti", caloriesPer100g: 165,
                      proteinPer100g: 31, carbsPer100g: 0, fatPer100g: 3.6,
                      unitWeight: nil, isCustom: false)
    FoodResultsCard(foods: [poulet], isAdded: { _ in false }, onAdd: { _ in })
        .padding()
        .background(Color.bg)
}
