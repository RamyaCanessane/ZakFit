//
//  MealTotalCard.swift
//  ZakFit
//
//  Created by Canessane Ramya on 10/12/2026.
//

import SwiftUI

struct MealTotalCard: View {
    let calories: Double
    let protein: Double
    let carbs: Double
    let fat: Double

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text("Total du repas")
                    .font(.system(size: 16, weight: .semibold))
                Spacer()
                Text("\(Display.integer(calories)) kcal")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(Color.mainOrange)
            }
            Text("P \(Display.integer(protein)) g · G \(Display.integer(carbs)) g · L \(Display.integer(fat)) g")
                .font(.system(size: 12))
                .foregroundStyle(Color.textGray)
        }
        .padding(14)
        .background(RoundedRectangle(cornerRadius: 22).fill(.white).stroke(.borderGray))
    }
}

#Preview {
    MealTotalCard(calories: 482, protein: 51, carbs: 50, fat: 7)
        .padding()
        .background(Color.bg)
}
