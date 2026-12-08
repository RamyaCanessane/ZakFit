//
//  AuthPasswordField.swift
//  ZakFit
//
//  Created by Canessane Ramya on 08/12/2026.
//

import SwiftUI

struct AuthPasswordField: View {
    let title: String
    @Binding var text: String
    var isNewPassword = false
    @State private var isVisible = false

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title.uppercased())
                .font(.system(size: 11, weight: .semibold))
                .foregroundStyle(Color.textGray)
            HStack {
                Group {
                    if isVisible {
                        TextField("Votre mot de passe", text: $text)
                    } else {
                        SecureField("Votre mot de passe", text: $text)
                    }
                }
                .font(.system(size: 14, weight: .regular))
                .textContentType(isNewPassword ? .newPassword : .password)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()

                Button {
                    isVisible.toggle()
                } label: {
                    Image(systemName: isVisible ? "eye" : "eye.slash")
                        .foregroundStyle(Color.textGray)
                }
            }
            .padding(.horizontal, 12)
            .frame(height: 46)
            .background(RoundedRectangle(cornerRadius: 10).fill(.white))
            .overlay(RoundedRectangle(cornerRadius: 10)
                .stroke(.borderGray))
        }
    }
}

#Preview {
    @Previewable @State var password = "MotDePasse123!"
    AuthPasswordField(title: "Mot de passe", text: $password)
        .padding()
        .background(Color.bg)
}
