//
//  AddMealView.swift
//  ZakFit
//
//  Created by Canessane Ramya on 10/12/2026.
//

import SwiftUI

struct AddMealView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var vm: AddMealViewModel
    @State private var showCustomFood = false
    let onSaved: () async -> Void

    init(date: Date, onSaved: @escaping () async -> Void) {
        _vm = State(initialValue: AddMealViewModel(date: date))
        self.onSaved = onSaved
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                section("Type de repas") {
                    HStack(spacing: 8) {
                        ForEach(vm.typeOrder, id: \.self) { type in
                            MealTypeTile(type: type, isSelected: vm.type == type) {
                                vm.type = type
                            }
                        }
                    }
                }

                section("Rechercher un aliment") {
                    FoodSearchField(text: $vm.searchText)
                    FoodResultsCard(foods: vm.searchResults,
                                    isAdded: { vm.isAdded($0) },
                                    onAdd: { vm.add($0) })
                    Button { showCustomFood = true } label: {
                        Label("Ajouter un aliment personnalisé", systemImage: "plus")
                            .font(.system(size: 13, weight: .medium))
                            .foregroundStyle(Color.mainOrange)
                    }
                }

                if !vm.items.isEmpty {
                    section("Aliments ajoutés") {
                        ForEach($vm.items) { $item in
                            DraftItemCard(item: $item,
                                          calories: vm.calories(of: item)) {
                                vm.remove(item)
                            }
                        }
                        MealTotalCard(calories: vm.totalCalories, protein: vm.totalProtein,
                                      carbs: vm.totalCarbs, fat: vm.totalFat)
                    }
                }

                FormMessages(error: vm.errorMessage, info: nil)
            }
            .padding(20)
        }
        .scrollDismissesKeyboard(.interactively)
        .background(Color.bg.ignoresSafeArea())
        .navigationTitle("Ajouter un repas")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar(.hidden, for: .tabBar)
        .safeAreaInset(edge: .bottom) {
            PrimaryButton(title: "Enregistrer", isLoading: vm.isLoading) {
                Task {
                    if await vm.save() {
                        await onSaved()
                        dismiss()
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 8)
            .background(Color.bg)
        }
        .sheet(isPresented: $showCustomFood) {
            CustomFoodSheet { food in vm.addCustomFood(food) }
        }
        .task { await vm.loadFoods() }
    }

    private func section<Content: View>(_ title: String,
                                        @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.system(size: 16, weight: .semibold))
            content()
        }
    }
}

#Preview {
    NavigationStack {
        AddMealView(date: .now) {}
    }
}
