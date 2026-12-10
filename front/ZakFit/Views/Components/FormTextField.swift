//
//  FormTextField.swift
//  ZakFit
//
//  Created by Canessane Ramya on 10/12/2026.
//

import SwiftUI

struct FormTextField: View {
    let title: String
    let placeholder: String
    @Binding var text: String
    var systemImage: String? = nil
    var keyboard: UIKeyboardType = .default

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.system(size: 12, weight: .bold))
                .foregroundStyle(.grayForm)
            HStack(spacing: 8) {
                if let systemImage {
                    Image(systemName: systemImage)
                        .foregroundStyle(Color.textGray)
                }
                TextField(placeholder, text: $text)
                    .font(.system(size: 13))
                    .keyboardType(keyboard)
                    .textInputAutocapitalization(keyboard == .emailAddress ? .never : .words)
                    .autocorrectionDisabled(keyboard == .emailAddress)
            }
            .padding(.horizontal, 12)
            .frame(height: 49)                                     
            .background(RoundedRectangle(cornerRadius: 14).fill(.white))
            .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.borderFormGray))
        }
    }
}

#Preview {
    @Previewable @State var text = "lina@exemple.fr"
    FormTextField(title: "Email", placeholder: "Email", text: $text,
                  systemImage: "envelope", keyboard: .emailAddress)
        .padding()
        .background(Color.bg)
}
