//
//  ActivityTypeChips.swift
//  ZakFit
//
//  Created by Canessane Ramya on 08/12/2026.
//

import SwiftUI

struct ActivityTypePicker: View {
    @Binding var selection: ActivityType?

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                chip(title: "Toutes", isSelected: selection == nil) { selection = nil }
                ForEach(ActivityType.allCases, id: \.self) { type in
                    chip(title: type.rawValue, isSelected: selection == type) { selection = type }
                }
            }
        }
    }

    private func chip(title: String, isSelected: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 11, weight: .medium))        // Figma
                .foregroundStyle(isSelected ? .white : Color.textGray)
                .padding(.horizontal, 12)
                .frame(height: 28)                               // Figma
                .background(Capsule().fill(isSelected ? Color.mainOrange : .white))
                .overlay(Capsule().stroke(Color.borderGray))
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    @Previewable @State var type: ActivityType?
    ActivityTypeChips(selection: $type)
        .padding()
        .background(Color.bg)
}


