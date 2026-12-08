//
//  LoginView.swift
//  ZakFit
//
//  Created by Canessane Ramya on 08/12/2026.
//

import Foundation
import SwiftUI

struct LoginView: View {
    @Environment(SessionManager.self) private var session
    @Bindable var vm: AuthViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            AuthTextField(title: "Adresse email", placeholder: "lina@exemple.fr",
                          text: $vm.email, isEmail: true)
            AuthPasswordField(title: "Mot de passe", text: $vm.password)
            FormMessages(error: vm.errorMessage, info: vm.infoMessage)
            PrimaryButton(title: "Se connecter", isLoading: vm.isLoading) {
                Task { await vm.login(session: session) }
            }
        }
    }
}

#Preview {
    LoginView(vm: AuthViewModel())
        .environment(SessionManager())
        .padding()
        .background(Color.bg)
}
