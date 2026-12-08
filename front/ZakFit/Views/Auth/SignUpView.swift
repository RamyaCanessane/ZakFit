//
//  SignUpView.swift
//  ZakFit
//
//  Created by Canessane Ramya on 08/12/2026.
//

import Foundation
import SwiftUI

struct SignUpView: View {
    @Bindable var vm: AuthViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            AuthTextField(title: "Nom", placeholder: "Martin", text: $vm.lastname)
            AuthTextField(title: "Prénom", placeholder: "Lina", text: $vm.firstname)
            AuthTextField(title: "Adresse email", placeholder: "lina@exemple.fr",
                          text: $vm.email, isEmail: true)
            AuthPasswordField(title: "Mot de passe", text: $vm.password, isNewPassword: true)
            Text("8 caractères minimum")
                .font(.system(size: 11, weight: .regular))  // Figma
                .foregroundStyle(Color.textGray)
            FormMessages(error: vm.errorMessage, info: vm.infoMessage)
            PrimaryButton(title: "S'inscrire", isLoading: vm.isLoading) {
                Task { await vm.register() }
            }
        }
    }
}

#Preview {
    SignUpView(vm: AuthViewModel())
        .padding()
        .background(Color.bg)
}
