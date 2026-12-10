//
//  FoodSearchField.swift
//  ZakFit
//
//  Created by Canessane Ramya on 10/12/2026.
//

import SwiftUI

struct FoodSearchField: View {
    @Binding var text: String

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(Color.textGray)
            TextField("Ex. poulet, avocat...", text: $text)
                .font(.system(size: 13))
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
            if !text.isEmpty {
                Button { text = "" } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(Color.textGray)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, 12)
        .frame(height: 48)
        .background(RoundedRectangle(cornerRadius: 13).fill(.white))
        .overlay(RoundedRectangle(cornerRadius: 13).stroke(Color.borderGray))
    }
}

#Preview {
    @Previewable @State var text = ""
    FoodSearchField(text: $text)
        .padding()
        .background(Color.bg)
}
