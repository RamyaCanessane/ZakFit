//
//  UnitTextField.swift
//  ZakFit
//
//  Created by Canessane Ramya on 08/12/2026.
//

import SwiftUI

struct UnitTextField: View {
    let title: String
    let placeholder: String
    let unit: String
    @Binding var text: String
    var keyboard: UIKeyboardType = .numberPad

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.system(size: 12, weight: .bold))
                .foregroundStyle(.grayForm)
            HStack {
                TextField(placeholder, text: $text)
                    .font(.system(size: 13, weight: .semibold))                    
                    .keyboardType(keyboard)
                Text(unit)
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(Color.textGray)
            }
            .padding(.horizontal, 12)
            .frame(height: 55)
            .background(RoundedRectangle(cornerRadius: 14).fill(.white))
            .overlay(RoundedRectangle(cornerRadius: 14).stroke(.borderFormGray))
        }
    }
}

#Preview {
    @Previewable @State var text = "45"
    UnitTextField(title: "Durée", placeholder: "45", unit: "minutes", text: $text)
        .padding()
        .background(Color.bg)
}

