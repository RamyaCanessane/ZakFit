//
//  MealTypeTile.swift
//  ZakFit
//
//  Created by Canessane Ramya on 10/12/2026.
//

import SwiftUI

struct MealTypeTile: View {
    let type: MealType
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Image(systemName: type.symbolName)
                Text(type.shortName)
                    .font(.system(size: 13, weight: .regular))
            }
            .foregroundStyle(isSelected ? Color.mainOrange : Color.textGray)
            .frame(maxWidth: .infinity)
            .frame(height: 66)
            .background(RoundedRectangle(cornerRadius: 14)
                .fill(isSelected ? Color.iconBg : .white))
            .overlay(RoundedRectangle(cornerRadius: 14)
                .stroke(isSelected ? Color.mainOrange : Color.borderFormGray,
                        lineWidth: isSelected ? 1.5 : 1))
        }
        .buttonStyle(.plain)
    }
}

private extension MealType {
    var shortName: String {
        self == .breakfast ? "Petit-déj." : rawValue
    }
}

#Preview {
    HStack {
        MealTypeTile(type: .breakfast, isSelected: false) {}
        MealTypeTile(type: .lunch, isSelected: true) {}
        MealTypeTile(type: .snack, isSelected: false) {}
        MealTypeTile(type: .dinner, isSelected: false) {}
    }
    .padding()
    .background(Color.bg)
}
