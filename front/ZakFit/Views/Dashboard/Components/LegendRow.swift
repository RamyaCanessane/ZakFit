//
//  LegendRow.swift
//  ZakFit
//
//  Created by Canessane Ramya on 10/12/2026.
//

import SwiftUI

struct LegendRow: View {
    let color: Color
    let title: String
    let value: String

    var body: some View {
        HStack(spacing: 6) {
            Circle().fill(color).frame(width: 6, height: 6)
            Text(title)
                .font(.system(size: 10))
                .foregroundStyle(Color.textGray)
            Spacer(minLength: 4)
            Text(value)
                .font(.system(size: 10, weight: .semibold))
        }
    }
}

#Preview {
    LegendRow(color: .mainOrange, title: "Consommées", value: "1 450 kcal")
        .padding()
        .background(Color.bg)
}
