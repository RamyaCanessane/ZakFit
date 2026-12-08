//
//  MainView.swift
//  ZakFit
//
//  Created by Canessane Ramya on 08/12/2026.
//

import Foundation
import SwiftUI

struct MainView: View {
    @State private var vm = AuthViewModel()

    var body: some View {
        ScrollView {
            VStack(spacing: 30) {
                AuthHeader()
                    .padding(.top, 40)

                Picker("Mode", selection: $vm.mode) {
                    ForEach(AuthMode.allCases, id: \.self) { mode in
                        Text(mode.rawValue).tag(mode)
                    }
                }
                .pickerStyle(.segmented)
                
                switch vm.mode {
                case .login: LoginView(vm: vm)
                case .signup: SignUpView(vm: vm)
                }
            }
            .padding(24)
        }
        .scrollDismissesKeyboard(.interactively)
        .background(Color.bg.ignoresSafeArea())
        .onChange(of: vm.mode) { _, newMode in
            vm.errorMessage = nil
            if newMode == .signup { vm.infoMessage = nil }
        }
    }
}

#Preview {
    MainView()
        .environment(SessionManager())
}
