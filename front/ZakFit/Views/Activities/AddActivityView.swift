//
//  AddActivityView.swift
//  ZakFit
//
//  Created by Canessane Ramya on 08/12/2026.
//

import SwiftUI

struct AddActivityView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var vm = AddActivityViewModel()
    let onSaved: () async -> Void

    private let typeOrder: [ActivityType] = [.strength, .walking, .cardio, .yoga]

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            VStack(alignment: .leading, spacing: 8) {
                Text("Type d'activité")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundStyle(.grayForm)
                LazyVGrid(columns: [GridItem(.flexible(), spacing: 8), GridItem(.flexible())],
                          spacing: 8) {
                    ForEach(typeOrder, id: \.self) { type in
                        ActivityTypeTile(type: type, isSelected: vm.type == type) {
                            vm.type = type
                        }
                    }
                }
            }

            UnitTextField(title: "Durée", placeholder: "45", unit: "minutes",
                          text: $vm.duration)
            UnitTextField(title: "Calories brûlées", placeholder: "Optionnel", unit: "kcal",
                          text: $vm.calories)

            FormMessages(error: vm.errorMessage, info: nil)

            Spacer()

            PrimaryButton(title: "Enregistrer", isLoading: vm.isLoading) {
                Task {
                    if await vm.save() {
                        await onSaved()
                        dismiss()
                    }
                }
            }
        }
        .padding(20)
        .background(Color.bg.ignoresSafeArea())
        .navigationTitle("Ajouter une activité")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar(.hidden, for: .tabBar)
        .scrollDismissesKeyboard(.interactively)
    }
}

#Preview {
    NavigationStack {
        AddActivityView {}
    }
}


