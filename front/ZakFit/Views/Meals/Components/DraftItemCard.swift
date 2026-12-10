//
//  DraftItemCard.swift
//  ZakFit
//
//  Created by Canessane Ramya on 10/12/2026.
//

import SwiftUI

struct DraftItemCard: View {
    @Binding var item: DraftMealItem
    let calories: Double
    let onRemove: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(item.food.name)
                        .font(.system(size: 13))
                    Text("\(Display.integer(item.food.caloriesPer100g)) kcal / 100 g")
                        .font(.system(size: 12))
                        .foregroundStyle(Color.textGray)
                }
                Spacer()
                Button(action: onRemove) {
                    Image(systemName: "trash")
                        .foregroundStyle(Color.textGray)
                }
                .buttonStyle(.plain)
            }

            Divider()

            HStack(spacing: 8) {
                VStack(alignment: .leading, spacing: 0) {
                    Text("Quantité")
                        .font(.system(size: 11))
                        .foregroundStyle(Color.textGray)
                    TextField("0", text: $item.quantityText)
                        .font(.system(size: 13))
                        .keyboardType(.decimalPad)
                }
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .frame(width: 90)
                .overlay(RoundedRectangle(cornerRadius: 11).stroke(Color.borderGray))

                Menu {
                    Button("g") { item.unit = .gram }
                    if item.food.unitWeight != nil {
                        Button("unité") { item.unit = .piece }
                    }
                } label: {
                    HStack(spacing: 4) {
                        Text(item.unit.rawValue)
                        Image(systemName: "chevron.down")
                    }
                    .font(.system(size: 13))
                    .foregroundStyle(.black)
                    .frame(height: 42)
                    .padding(.horizontal, 10)
                    .overlay(RoundedRectangle(cornerRadius: 11).stroke(Color.borderGray))
                }

                Spacer()

                Text("\(Display.integer(calories)) kcal")
                    .font(.system(size: 13, weight: .medium))
            }
        }
        .padding(14)
        .background(RoundedRectangle(cornerRadius: 22).fill(.white).stroke(.borderGray))
    }
}

#Preview {
    @Previewable @State var item = DraftMealItem(
        food: Food(id: UUID(), name: "Poulet, blanc rôti", caloriesPer100g: 165,
                   proteinPer100g: 31, carbsPer100g: 0, fatPer100g: 3.6,
                   unitWeight: nil, isCustom: false),
        quantityText: "150", unit: .gram)
    DraftItemCard(item: $item, calories: 248) {}
        .padding()
        .background(Color.bg)
}
