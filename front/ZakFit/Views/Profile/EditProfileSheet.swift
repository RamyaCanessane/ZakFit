//
//  EditProfileSheet.swift
//  ZakFit
//
//  Created by Canessane Ramya on 10/12/2026.
//

import SwiftUI

struct EditProfileSheet: View {
    @Bindable var vm: ProfileViewModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    Text("Modifier le profil")
                        .font(.system(size: 19, weight: .regular))
                    Spacer()
                    Button { dismiss() } label: {
                        Image(systemName: "xmark")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(Color.textGray)
                            .frame(width: 40, height: 40)
                            .background(Circle().fill(Color.borderGray))
                    }
                }

                FormTextField(title: "Prénom", placeholder: "Prénom", text: $vm.firstname)
                FormTextField(title: "Nom", placeholder: "Nom", text: $vm.lastname)
                FormTextField(title: "Email", placeholder: "lina@exemple.fr", text: $vm.email,
                              systemImage: "envelope", keyboard: .emailAddress)
                UnitTextField(title: "Taille", placeholder: "168", unit: "cm",
                              text: $vm.height)
                UnitTextField(title: "Poids", placeholder: "64", unit: "kg",
                              text: $vm.weight, keyboard: .decimalPad)
                FormTextField(title: "Préférences alimentaires (facultatif)",
                              placeholder: "Ex. : végétarien, sans lactose...",
                              text: $vm.dietPreference)

                VStack(alignment: .leading, spacing: 6) {
                    Text("Objectif de santé")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundStyle(.grayForm)
                    Menu {
                        Picker("Objectif de santé", selection: $vm.healthGoal) {
                            Text("Non défini").tag(UserHealthGoal?.none)
                            ForEach(UserHealthGoal.allCases, id: \.self) { goal in
                                Text(goal.label).tag(Optional(goal))
                            }
                        }
                    } label: {
                        HStack {
                            Text(vm.healthGoal?.rawValue ?? "Non défini")
                                .font(.system(size: 13))
                                .foregroundStyle(.black)
                            Spacer()
                            Image(systemName: "chevron.down")
                                .foregroundStyle(Color.textGray)
                        }
                        .padding(.horizontal, 12)
                        .frame(height: 49)
                        .background(RoundedRectangle(cornerRadius: 14).fill(.white))
                        .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.borderFormGray))
                    }
                }

                FormMessages(error: vm.formError, info: nil)

                PrimaryButton(title: "Enregistrer", isLoading: vm.isSaving) {
                    Task {
                        if await vm.save() { dismiss() }
                    }
                }
            }
            .padding(20)
        }
        .scrollDismissesKeyboard(.interactively)
        .background(Color.bg.ignoresSafeArea())
        .presentationDragIndicator(.visible)
    }
}

#Preview {
    EditProfileSheet(vm: ProfileViewModel())
}
