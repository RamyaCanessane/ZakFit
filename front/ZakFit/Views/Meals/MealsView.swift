//
//  MealsView.swift
//  ZakFit
//
//  Created by Canessane Ramya on 09/12/2026.
//

import SwiftUI

struct MealsView: View {
    @State private var vm = MealsViewModel()

    var body: some View {
        NavigationStack {
            List {
                Text("Mes repas")
                    .font(.system(size: 28, weight: .bold))
                    .plainRow()

                DayNavigator(label: vm.dayLabel,
                             onPrevious: { vm.changeDay(by: -1) },
                             onNext: { vm.changeDay(by: 1) })
                    .plainRow()

                MealSummaryCard(
                    calories: vm.totalCalories, calorieGoal: vm.goal?.dailyCalories,
                    protein: vm.totalProtein, proteinGoal: vm.goal?.dailyProtein,
                    carbs: vm.totalCarbs, carbsGoal: vm.goal?.dailyCarbs,
                    fat: vm.totalFat, fatGoal: vm.goal?.dailyFat)
                    .plainRow()

                if let error = vm.errorMessage {
                    FormMessages(error: error, info: nil)
                        .plainRow()
                }

                ForEach(vm.sections) { section in
                    MealSectionCard(section: section) { vm.calories(for: $0) }
                        .plainRow()
                }
            }
            .listStyle(.plain)
            .scrollContentBackground(.hidden)
            .background(Color.bg.ignoresSafeArea())
            .toolbar(.hidden, for: .navigationBar)
            .refreshable { await vm.load() }
            .task(id: vm.selectedDate) { await vm.load() }
        }
    }
}

private extension View {
    func plainRow() -> some View {
        self
            .listRowSeparator(.hidden)
            .listRowBackground(Color.clear)
            .listRowInsets(EdgeInsets(top: 6, leading: 20, bottom: 6, trailing: 20))
    }
}

#Preview {
    MealsView()
}
