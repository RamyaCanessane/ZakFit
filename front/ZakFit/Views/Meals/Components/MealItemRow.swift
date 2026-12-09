//
//  MealItemRow.swift
//  ZakFit
//
//  Created by Canessane Ramya on 09/12/2026.
//

import SwiftUI

struct MealItemRow: View {
    let item: MealItem
    let calories: Double

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(item.name)
                    .font(.system(size: 13, weight: .regular))
                Text(quantityText)
                    .font(.system(size: 11, weight: .regular))
                    .foregroundStyle(Color.textGray)
            }
            Spacer()
            Text("\(Display.integer(calories)) kcal")
                .font(.system(size: 13, weight: .medium))            
                .foregroundStyle(Color.textGray)
        }
    }

    private var quantityText: String {
        let quantity = Display.quantity(item.quantity)
        switch item.unit {
        case .gram: return "\(quantity) g"
        case .piece: return item.quantity > 1 ? "\(quantity) unités" : "\(quantity) unité"
        }
    }
}

#Preview {
    MealItemRow(item: MealItem(foodID: UUID(), name: "Porridge aux fruits",
                               quantity: 250, unit: .gram),
                calories: 330)
        .padding()
}
