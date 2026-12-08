//
//  FormMessages.swift
//  ZakFit
//
//  Created by Canessane Ramya on 08/12/2026.
//

import SwiftUI

struct FormMessages: View {
    let error: String?
    let info: String?

    var body: some View {
        if let error {
            Text(error)
                .font(.system(size: 13, weight: .regular))
                .foregroundStyle(.red)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        if let info {
            Text(info)
                .font(.system(size: 13, weight: .regular))
                .foregroundStyle(.green)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}

#Preview() {
    VStack {
        FormMessages(error: "Email ou mot de passe incorrect.", info: nil)
    }
    .padding()
}


