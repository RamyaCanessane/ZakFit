//
//  ActivityFiltersSheet.swift
//  ZakFit
//
//  Created by Canessane Ramya on 08/12/2026.
//

import SwiftUI

struct ActivityFiltersSheet: View {
    @Bindable var vm: ActivitiesViewModel
    @Environment(\.dismiss) private var dismiss

    private let durations = [0, 15, 30, 60]

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            HStack {
                Text("Filtres")
                    .font(.system(size: 19, weight: .regular))
                Spacer()
                Button { dismiss() } label: {
                    Image(systemName: "xmark")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(.textGray)
                        .frame(width: 40, height: 40)
                        .background(Circle().fill(.borderGray))
                }
            }

            VStack(alignment: .leading, spacing: 10) {
                Text("Durée minimum")
                    .font(.system(size: 12, weight: .bold))
                HStack(spacing: 8) {
                    ForEach(durations, id: \.self) { minutes in
                        durationChip(minutes)
                    }
                }
            }

            VStack(alignment: .leading, spacing: 10) {
                Text("Plage de dates")
                    .font(.system(size: 12, weight: .bold))
                HStack(spacing: 11) {
                    dateField(title: "Du", date: $vm.dateFrom)
                    Spacer()
                    Text("–")
                    Spacer()
                    dateField(title: "Au", date: $vm.dateTo)
                }
            }

            HStack(spacing: 12) {
                Button("Réinitialiser") { vm.resetFilters() }
                    .font(.system(size: 16, weight: .heavy))
                    .foregroundStyle(.primary)
                    .frame(maxWidth: .infinity)
                let count = vm.visibleActivities.count
                PrimaryButton(title: "Afficher \(count) résultat\(count > 1 ? "s" : "")") {
                    dismiss()
                }
            }
        }
        .padding(20)
        .environment(\.locale, Locale(identifier: "fr_FR"))
        .presentationDetents([.height(380)])
        .presentationDragIndicator(.visible)
    }

    private func durationChip(_ minutes: Int) -> some View {
        let isSelected = vm.minDuration == minutes
        return Button { vm.minDuration = minutes } label: {
            Text(minutes == 0 ? "Toutes" : "\(minutes) min")
                .font(.system(size: 11, weight: .medium))
                .foregroundStyle(isSelected ? Color.mainOrange : Color.textGray)
                .frame(maxWidth: .infinity)
                .frame(height: 32)
                .background(RoundedRectangle(cornerRadius: 9)
                    .fill(isSelected ? Color.iconBg : .white))
                .overlay(RoundedRectangle(cornerRadius: 9)
                    .stroke(isSelected ? Color.mainOrange : Color.borderGray))
        }
        .buttonStyle(.plain)
    }

    private func dateField(title: String, date: Binding<Date?>) -> some View {
        HStack(spacing: 6) {
            Text(title)
                .textCase(.uppercase)
                .font(.system(size: 10))
                .foregroundStyle(Color.textGray)
            DatePicker(title,
                       selection: Binding(get: { date.wrappedValue ?? .now },
                                          set: { date.wrappedValue = $0 }),
                       in: ...Date.now,
                       displayedComponents: .date)
                .labelsHidden()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    ActivityFiltersSheet(vm: ActivitiesViewModel())
}


