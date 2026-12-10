//
//  ProfileInfoRow.swift
//  ZakFit
//
//  Created by Canessane Ramya on 10/12/2026.
//

import SwiftUI

struct ProfileInfoRow: View {
    let title: String
    let value: String

    var body: some View {
        HStack {
            Text(title)
                .font(.system(size: 11))
                .foregroundStyle(Color.textGray)
            Spacer()
            Text(value)
                .font(.system(size: 12, weight: .semibold))
        }
        .padding(.vertical, 12)
    }
}

#Preview {
    ProfileInfoRow(title: "Taille", value: "168 cm")
        .padding()
        .background(Color.bg)
}
