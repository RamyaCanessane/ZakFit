//
//  ActivitiesView.swift
//  ZakFit
//
//  Created by Canessane Ramya on 08/12/2026.
//

import SwiftUI

struct ActivitiesView: View {
    @State private var vm = ActivitiesViewModel()
    @State private var showAdd = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    HStack {
                        Text("Activités")
                            .font(.system(size: 28, weight: .bold))   
                        Spacer()
                        Button { showAdd = true } label: {
                            Image(systemName: "plus")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundStyle(.white)
                                .frame(width: 40, height: 40)
                                .background(Circle().fill(.mainOrange))
                        }
                    }

                    Picker("Période", selection: $vm.period) {
                        ForEach(ActivityPeriod.allCases, id: \.self) { period in
                            Text(period.rawValue).tag(period)
                        }
                    }
                    .pickerStyle(.segmented)

                    ActivityTypePicker(selection: $vm.selectedType)

                    HStack {
                        let count = vm.visibleActivities.count
                        Text("\(count) activité\(count > 1 ? "s" : "")")
                            .font(.system(size: 11))
                            .foregroundStyle(Color.textGray)
                        Spacer()
                        Button {
                            vm.newestFirst.toggle()
                        } label: {
                            HStack(spacing: 4) {
                                Text(vm.newestFirst ? "Date récente" : "Date ancienne")
                                Image(systemName: vm.newestFirst ? "chevron.down" : "chevron.up")
                            }
                            .font(.system(size: 10, weight: .medium)) 
                            .foregroundStyle(.black)
                        }
                    }

                    FormMessages(error: vm.errorMessage, info: nil)

                    if vm.groups.isEmpty && !vm.isLoading && vm.errorMessage == nil {
                        Text("Aucune activité")
                            .font(.system(size: 13))
                            .foregroundStyle(Color.textGray)
                            .frame(maxWidth: .infinity)
                            .padding(.top, 40)
                    }

                    ForEach(vm.groups) { group in
                        VStack(alignment: .leading, spacing: 8) {
                            ActivityWeekHeader(
                                title: vm.period == .week ? "Cette semaine" : "Semaine \(group.number)",
                                dateRange: group.dateRange,
                                sessionCount: vm.period == .month ? group.activities.count : nil)
                            ForEach(group.activities) { activity in
                                ActivityRow(activity: activity)
                            }
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
                .padding(.bottom, 24)
            }
            .background(Color.bg.ignoresSafeArea())
            .toolbar(.hidden, for: .navigationBar)
            .navigationDestination(isPresented: $showAdd) {
                AddActivityView { await vm.load() }
            }
            .refreshable { await vm.load() }
            .task { await vm.load() }
        }
    }
}

#Preview {
    ActivitiesView()
}
