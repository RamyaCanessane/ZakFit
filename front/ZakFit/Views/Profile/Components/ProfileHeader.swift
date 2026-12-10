//
//  ProfileHeader.swift
//  ZakFit
//
//  Created by Canessane Ramya on 10/12/2026.
//

import SwiftUI

struct ProfileHeader: View {
    let initials: String
    let fullName: String

    var body: some View {
        VStack(spacing: 8) {
            Circle()
                .fill(Color.mainOrange)
                .frame(width: 100, height: 100)
                .overlay(
                    Text(initials)
                        .font(.system(size: 28, weight: .bold))
                        .foregroundStyle(.white))
            Text(fullName)
                .font(.system(size: 19, weight: .bold))
        }
    }
}

#Preview {
    ProfileHeader(initials: "LM", fullName: "Lina Martin")
        .padding()
        .background(Color.bg)
}
