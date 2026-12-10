//
//  TodayActivities.swift
//  ZakFit
//
//  Created by Canessane Ramya on 10/12/2026.
//

import SwiftUI

struct TodayActivitiesCard: View {
    let minutes: Int
    let calories: Int
    let sessions: Int
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 14) {
                HStack(spacing: 10) {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color.iconBg)
                        .frame(width: 36, height: 36)
                        .overlay(
                            Image(systemName: "waveform.path.ecg")
                                .foregroundStyle(Color.mainOrange))
                    Text("Activités du jour")
                        .font(.system(size: 16, weight: .semibold))
                    Spacer()
                    Image(systemName: "chevron.right")
                        .foregroundStyle(.black)
                }

                HStack {
                    stat("\(minutes)", "minutes")
                    Divider().frame(height: 28)
                    stat("\(calories)", "kcal brûlées")
                    Divider().frame(height: 28)
                    stat("\(sessions)", "séances")
                }
            }
            .padding(14)
            .background(RoundedRectangle(cornerRadius: 22).fill(.white).stroke(.borderGray))
        }
        .buttonStyle(.plain)
    }

    private func stat(_ value: String, _ caption: String) -> some View {
        VStack(spacing: 2) {
            Text(value)
                .font(.system(size: 16, weight: .semibold))
            Text(caption)
                .font(.system(size: 11))
                .foregroundStyle(Color.textGray)
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    TodayActivitiesCard(minutes: 48, calories: 365, sessions: 2) {}
        .padding()
        .background(Color.bg)
}
