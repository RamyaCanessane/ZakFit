//
//  WeekBalanceCard.swift
//  ZakFit
//
//  Created by Canessane Ramya on 10/12/2026.
//

import SwiftUI
import Charts

struct WeekBalanceCard: View {
    let points: [WeekChartPoint]

    private static let dayLetters = ["L", "M", "M", "J", "V", "S", "D"]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            DashboardCardHeader(eyebrow: "Cette semaine", title: "Balance calorique")

            HStack(spacing: 12) {
                legend("Consommées", .mainOrange)
                legend("Brûlées", .graphPeach)
            }

            Chart(points) { point in
                BarMark(x: .value("Jour", point.day),
                        y: .value("kcal", point.value),
                        width: .fixed(8))
                    .foregroundStyle(by: .value("Série", point.series))
                    .position(by: .value("Série", point.series))
                    .cornerRadius(3)
            }
            .chartForegroundStyleScale(["Consommées": Color.mainOrange,
                                        "Brûlées": Color.graphPeach])
            .chartLegend(.hidden)
            .chartXAxis {
                AxisMarks { value in
                    AxisValueLabel {
                        if let key = value.as(String.self), let index = Int(key) {
                            Text(Self.dayLetters[index])
                                .font(.system(size: 11, weight: .medium))
                        }
                    }
                }
            }
            .chartYAxis {
                AxisMarks(values: .automatic(desiredCount: 3))
            }
            .frame(height: 130)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(RoundedRectangle(cornerRadius: 22).fill(.white).stroke(.borderGray)) // Figma
    }

    private func legend(_ title: String, _ color: Color) -> some View {
        HStack(spacing: 4) {
            RoundedRectangle(cornerRadius: 3).fill(color).frame(width: 8, height: 8)
            Text(title)
                .font(.system(size: 11, weight: .medium))
                .foregroundStyle(Color.textGray)
        }
    }
}

#Preview {
    let consumed: [Double] = [1800, 2100, 1500, 1950, 1700, 0, 0]
    let burned: [Double] = [350, 0, 420, 300, 0, 0, 0]
    let points = (0..<7).flatMap { index in
        [WeekChartPoint(day: String(index), series: "Consommées", value: consumed[index]),
         WeekChartPoint(day: String(index), series: "Brûlées", value: burned[index])]
    }
    WeekBalanceCard(points: points)
        .padding()
        .background(Color.bg)
}
