//
//  AuthTextField.swift
//  ZakFit
//
//  Created by Canessane Ramya on 08/12/2026.
//

import SwiftUI

struct AuthTextField: View {
    let title: String
    let placeholder: String
    @Binding var text: String
    var isEmail = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title.uppercased())
                .font(.system(size: 11, weight: .semibold))
                .foregroundStyle(Color.textGray)
            TextField(placeholder, text: $text)
                .font(.system(size: 14, weight: .regular))
                .keyboardType(isEmail ? .emailAddress : .default)
                .textContentType(isEmail ? .emailAddress : nil)
                .textInputAutocapitalization(isEmail ? .never : .words)
                .autocorrectionDisabled()
                .padding(.horizontal, 12)
                .frame(height: 46)
                .background(RoundedRectangle(cornerRadius: 10).fill(.white))
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(.borderGray)
                )
        }
    }
}


#Preview {
    @Previewable @State var text = ""
    AuthTextField(title: "Adresse email", placeholder: "lina@exemple.fr",
                  text: $text, isEmail: true)
    .padding()
    .background(Color.bg)
}

