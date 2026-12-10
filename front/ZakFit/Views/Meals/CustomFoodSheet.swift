//
//  CustomFoodSheet.swift
//  ZakFit
//
//  Created by Canessane Ramya on 10/12/2026.
//

import SwiftUI

struct CustomFoodSheet: View {
    @Environment(\.dismiss) private var dismiss
    @State private var vm = CustomFoodViewModel()
    let onCreated: (Food) -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    Text("Aliment personnalisé")
                        .font(.system(size: 17, weight: .regular))
                    Spacer()
                    Button { dismiss() } label: {
                        Image(systemName: "xmark")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(Color.textGray)
                            .frame(width: 40, height: 40)
                            .background(Circle().fill(.borderGray))

                    }
                }

                Text("Valeurs nutritionnelles pour 100 g")
                    .font(.system(size: 11))
                    .foregroundStyle(Color.textGray)

                FormTextField(title: "Nom de l'aliment", placeholder: "Ex. Granola maison",
                              text: $vm.name)
                UnitTextField(title: "Calories", placeholder: "0", unit: "kcal",
                              text: $vm.calories, keyboard: .decimalPad)
                UnitTextField(title: "Protéines", placeholder: "0", unit: "g",
                              text: $vm.protein, keyboard: .decimalPad)
                UnitTextField(title: "Glucides", placeholder: "0", unit: "g",
                              text: $vm.carbs, keyboard: .decimalPad)
                UnitTextField(title: "Lipides", placeholder: "0", unit: "g",
                              text: $vm.fat, keyboard: .decimalPad)

                FormMessages(error: vm.errorMessage, info: nil)

                PrimaryButton(title: "Ajouter l'aliment", isLoading: vm.isLoading) {
                    Task {
                        if let food = await vm.save() {
                            onCreated(food)
                            dismiss()
                        }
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
    CustomFoodSheet { _ in }
}
