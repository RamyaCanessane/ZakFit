//
//  DashboardView.swift
//  ZakFit
//
//  Created by Canessane Ramya on 10/12/2026.
//

import SwiftUI

struct DashboardView: View {
    @State private var vm = DashboardViewModel()
    let onShowActivities: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                Text("Tableau de bord")
                    .font(.system(size: 28, weight: .bold))
                    .padding(.bottom, 4)

                HStack(alignment: .top, spacing: 12) {
                    CaloriesCard(consumed: vm.consumedCalories,
                                 goal: vm.calorieGoal,
                                 remaining: vm.remainingCalories)
                    MacrosCard(protein: vm.protein, proteinGoal: vm.proteinGoal,
                               carbs: vm.carbs, carbsGoal: vm.carbsGoal,
                               fat: vm.fat, fatGoal: vm.fatGoal,
                               calories: vm.consumedCalories)
                }

                TodayActivitiesCard(minutes: vm.activityMinutes,
                                    calories: vm.burnedCalories,
                                    sessions: vm.sessions,
                                    onTap: onShowActivities)

                WeekBalanceCard(points: vm.weekPoints)

                FormMessages(error: vm.errorMessage, info: nil)
            }
            .padding(.horizontal, 20)
            .padding(.top, 8)
            .padding(.bottom, 24)
        }
        .background(Color.bg.ignoresSafeArea())
        .refreshable { await vm.load() }
        .onAppear { Task { await vm.load() } }
    }
}

#Preview {
    DashboardView {}
}
