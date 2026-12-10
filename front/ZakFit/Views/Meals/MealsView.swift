//
//  MealsView.swift
//  ZakFit
//
//  Created by Canessane Ramya on 09/12/2026.
//

import SwiftUI

struct MealsView: View {
    @State private var vm = MealsViewModel()
    @State private var showAdd = false
    @State private var sectionToDelete: MealSection?
    
    var body: some View {
        NavigationStack {
            List {
                HStack {
                    Text("Mes repas")
                        .font(.system(size: 28, weight: .bold))
                    Spacer()
                    Button { showAdd = true } label: {
                        Image(systemName: "plus")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(.white)
                            .frame(width: 40, height: 40)
                            .background(Circle().fill(Color.mainOrange))
                    }
                    .buttonStyle(.borderless)
                }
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
                        .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                            if !section.meals.isEmpty {
                                Button(role: .destructive) {
                                    sectionToDelete = section
                                } label: {
                                    Label("Supprimer", systemImage: "trash")
                                }
                            }
                        }
                }
            }
            .listStyle(.plain)
            .scrollContentBackground(.hidden)
            .background(Color.bg.ignoresSafeArea())
            .toolbar(.hidden, for: .navigationBar)
            .navigationDestination(isPresented: $showAdd) {
                AddMealView(date: vm.selectedDate) { await vm.load() }
            }
            .confirmationDialog(
                "Supprimer ce repas ?",
                isPresented: Binding(get: { sectionToDelete != nil },
                                     set: { if !$0 { sectionToDelete = nil } }),
                titleVisibility: .visible,
                presenting: sectionToDelete
            ) { section in
                Button("Supprimer", role: .destructive) {
                    Task { await vm.delete(section) }
                }
            } message: { section in
                Text("Le repas « \(section.type.rawValue) » sera supprimé.")
            }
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
