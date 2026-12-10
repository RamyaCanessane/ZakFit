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

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.system(size: 12, weight: .bold))
            TextField(placeholder, text: $text)
                .font(.system(size: 13))
                .padding(.horizontal, 12)
                .frame(height: 49)
                .background(RoundedRectangle(cornerRadius: 14).fill(.white))
                .overlay(RoundedRectangle(cornerRadius: 14).stroke(.borderFormGray))
        }
    }
}

#Preview {
    @Previewable @State var text = ""
    FormTextField(title: "Nom de l'aliment", placeholder: "Ex. Granola maison", text: $text)
        .padding()
        .background(Color.bg)
}
