//
//  ActivityWeakHeader.swift
//  ZakFit
//
//  Created by Canessane Ramya on 08/12/2026.
//

import SwiftUI

struct ActivityWeekHeader: View {
    let title: String
    let dateRange: String
    let sessionCount: Int?   // nil dans la vue Semaine

    var body: some View {
        HStack(spacing: 6) {
            Text(title)
                .font(.system(size: 13, weight: .bold))
            Text(dateRange)
                .font(.system(size: 9, weight: .regular))
                .foregroundStyle(Color.textGray)
            Spacer()
            if let sessionCount {
                Text("\(sessionCount) séance\(sessionCount > 1 ? "s" : "")")
                    .font(.system(size: 9, weight: .bold))
                    .foregroundStyle(Color.mainOrange)
                    .padding(.horizontal, 7)
                    .padding(.vertical, 4)
                    .background(RoundedRectangle(cornerRadius: 8).fill(.iconBg))
            }
        }
    }
}

#Preview {
    VStack {
        ActivityWeekHeader(title: "Cette semaine", dateRange: "12–18 mai", sessionCount: nil)
        ActivityWeekHeader(title: "Semaine 4", dateRange: "12–18 mai", sessionCount: 3)
    }
    .padding()
    .background(Color.bg)
}
