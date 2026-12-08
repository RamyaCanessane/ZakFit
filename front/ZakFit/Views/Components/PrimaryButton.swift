//
//  PrimaryButton.swift
//  ZakFit
//
//  Created by Canessane Ramya on 08/12/2026.
//

import SwiftUI

struct PrimaryButton: View {
    let title: String
    var isLoading = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Group {
                if isLoading {
                    ProgressView().tint(.white)
                } else {
                    Text(title)
                        .font(.system(size: 16, weight: .heavy))
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            .background(.mainOrange)
            .foregroundStyle(.white)
            .clipShape(RoundedRectangle(cornerRadius: 15))
        }
        .disabled(isLoading)
    }
}

#Preview {
    PrimaryButton(title: "Se connecter") {}
        .padding()
}


