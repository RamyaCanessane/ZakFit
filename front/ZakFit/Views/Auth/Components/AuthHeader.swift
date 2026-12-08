//
//  AuthHeader.swift
//  ZakFit
//
//  Created by Canessane Ramya on 08/12/2026.
//

import SwiftUI

struct AuthHeader: View {
    var body: some View {
        VStack(spacing: 10) {
            Image("logo")
                .resizable()
                .scaledToFit()
                .frame(width: 72)
                .clipShape(.rect(cornerRadius: 16))
            Text("\(Text("Zak").foregroundStyle(Color.mainOrange).fontWeight(.bold))\(Text("Fit").foregroundStyle(.fitText).fontWeight(.medium))")
                .font(.system(size: 28))
        }
    }
}

#Preview {
    AuthHeader()
}
