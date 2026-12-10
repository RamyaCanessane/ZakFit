//
//  DonutChart.swift
//  ZakFit
//
//  Created by Canessane Ramya on 10/12/2026.
//

import SwiftUI
import Charts

struct DonutSlice: Identifiable {
    let label: String
    let value: Double
    let color: Color

    var id: String { label }
}

struct DonutChart: View {
    let slices: [DonutSlice]
    let centerValue: String
    let centerCaption: String

    private var visibleSlices: [DonutSlice] {
        slices.contains { $0.value > 0 }
            ? slices
        : [DonutSlice(label: "Vide", value: 1, color: .graphPeach)]
    }

    var body: some View {
        Chart(visibleSlices) { slice in
            SectorMark(angle: .value(slice.label, slice.value),
                       innerRadius: .ratio(0.72),
                       angularInset: 1)
                .foregroundStyle(slice.color)
        }
        .chartLegend(.hidden)
        .frame(width: 116, height: 116)
        .overlay {
            VStack(spacing: 0) {
                Text(centerValue)
                    .font(.system(size: 21, weight: .bold))
                Text(centerCaption)
                    .font(.system(size: 9))
                    .foregroundStyle(Color.textGray)
                    .minimumScaleFactor(0.7)
            }
            .frame(width: 64)
        }
    }
}

#Preview {
    DonutChart(slices: [DonutSlice(label: "Consommées", value: 1450, color: .mainOrange),
                        DonutSlice(label: "Restantes", value: 550, color: .graphPeach)],
               centerValue: "1 450", centerCaption: "/ 2 000 kcal")
        .padding()
        .background(Color.bg)
}
