//
//  DashboardCardHeader.swift
//  ZakFit
//
//  Created by Canessane Ramya on 10/12/2026.
//

import SwiftUI

struct DashboardCardHeader: View {
    let eyebrow: String
    let title: String

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(eyebrow.uppercased())
                .font(.system(size: 11, weight: .medium))
                .foregroundStyle(Color.mainOrange)
            Text(title)
                .font(.system(size: 16, weight: .semibold))
        }
    }
}

#Preview {
    DashboardCardHeader(eyebrow: "Calories", title: "Consommées")
        .padding()
        .background(Color.bg)
}
