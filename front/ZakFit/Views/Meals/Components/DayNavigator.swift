//
//  DayNavigator.swift
//  ZakFit
//
//  Created by Canessane Ramya on 09/12/2026.
//

import SwiftUI

struct DayNavigator: View {
    let label: String
    let onPrevious: () -> Void
    let onNext: () -> Void

    var body: some View {
        HStack {
            Button(action: onPrevious) {
                Image(systemName: "chevron.left")
                    .frame(width: 32, height: 32)
            }
            Spacer()
            HStack(spacing: 6) {
                Image(systemName: "calendar")
                    .foregroundStyle(.black)
                    .font(.system(size: 16, weight: .regular))
                Text(label)
            }
            .font(.system(size: 13, weight: .regular))
            Spacer()
            Button(action: onNext) {
                Image(systemName: "chevron.right")
                    .frame(width: 32, height: 32)
            }
        }
        .buttonStyle(.borderless)   // évite que toute la ligne de la List soit un bouton
        .foregroundStyle(Color.textGray)
    }
}

#Preview {
    DayNavigator(label: "Aujourd'hui", onPrevious: {}, onNext: {})
        .padding()
        .background(Color.bg)
}

