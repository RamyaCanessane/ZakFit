//
//  ActivityTypeTile.swift
//  ZakFit
//
//  Created by Canessane Ramya on 08/12/2026.
//

import SwiftUI

struct ActivityTypeTile: View {
    let type: ActivityType
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                Image(systemName: type.symbolName)
                    .foregroundStyle(type.symbolColor)
                Text(type.rawValue)
                    .font(.system(size: 11, weight: .bold))
                    .foregroundStyle(type.symbolColor)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 88)
            .background(RoundedRectangle(cornerRadius: 12).fill(type.backgroundColor))
            .overlay(RoundedRectangle(cornerRadius: 12)
                .stroke(type.borderColor, lineWidth: isSelected ? 3 : 1.5))
            .opacity(isSelected ? 1 : 0.6)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    VStack {
        HStack {
            ActivityTypeTile(type: .cardio, isSelected: true) {}
            ActivityTypeTile(type: .yoga, isSelected: false) {}
        }
        HStack {
            ActivityTypeTile(type: .walking, isSelected: false) {}
            ActivityTypeTile(type: .strength, isSelected: false) {}
        }
    }
    .padding(8)
    .background(Color.bg)
}


