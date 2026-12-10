//
//  ProfileView.swift
//  ZakFit
//
//  Created by Canessane Ramya on 10/12/2026.
//

import SwiftUI

struct ProfileView: View {
    @Environment(SessionManager.self) private var session
    @State private var vm = ProfileViewModel()
    @State private var showEdit = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                HStack {
                    Text("Profil")
                        .font(.system(size: 28, weight: .bold))
                    Spacer()
                    Button {
                        vm.prepareForm()
                        showEdit = true
                    } label: {
                        Text("Modifier")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundStyle(.primary)
                            .frame(width: 64, height: 26)
                    }
                    .disabled(vm.user == nil)
                    .buttonStyle(.glass)
                }

                ProfileHeader(initials: vm.initials, fullName: vm.fullName)
                    .frame(maxWidth: .infinity)

                section("Informations personnelles") {
                    ProfileInfoRow(title: "Prénom", value: vm.user?.firstname ?? "")
                    Divider()
                    ProfileInfoRow(title: "Nom", value: vm.user?.lastname ?? "")
                    Divider()
                    ProfileInfoRow(title: "Email", value: vm.user?.email ?? "")
                    Divider()
                    ProfileInfoRow(title: "Taille", value: vm.heightText)
                    Divider()
                    ProfileInfoRow(title: "Poids", value: vm.weightText)
                    Divider()
                    ProfileInfoRow(title: "Préférences alimentaires", value: vm.dietText)
                }

                section("Objectif") {
                    ProfileInfoRow(title: "Objectif de santé", value: vm.healthGoalText)
                        .frame(height: 66)
                }

                FormMessages(error: vm.errorMessage, info: nil)

                Button {
                    session.logout()
                } label: {
                    Label("Se déconnecter", systemImage: "rectangle.portrait.and.arrow.right")
                        .font(.system(size: 11, weight: .bold))
                        .foregroundStyle(Color.logoutButton)
                        .frame(maxWidth: .infinity)
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 8)
            .padding(.bottom, 24)
        }
        .background(Color.bg.ignoresSafeArea())
        .refreshable { await vm.load() }
        .task { await vm.load() }
        .sheet(isPresented: $showEdit) {
            EditProfileSheet(vm: vm)
        }
    }

    private func section<Content: View>(_ title: String,
                                        @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.system(size: 16, weight: .semibold))
            VStack(spacing: 6) {
                content()
            }
            .padding(.horizontal, 16)
            .background(RoundedRectangle(cornerRadius: 22).fill(.white).stroke(.borderGray))
        }
    }
}

#Preview {
    ProfileView()
        .environment(SessionManager())
}
