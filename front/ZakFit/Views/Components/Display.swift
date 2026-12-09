//
//  Display.swift
//  ZakFit
//
//  Created by Canessane Ramya on 09/12/2026.
//

import Foundation

enum Display {
    /// 1450 → "1 450"
    static func integer(_ value: Double) -> String {
        value.formatted(.number.precision(.fractionLength(0)).locale(Locale(identifier: "fr_FR")))
    }

    /// 150 → "150", 1.5 → "1,5"
    static func quantity(_ value: Double) -> String {
        value.formatted(.number.precision(.fractionLength(0...1)).locale(Locale(identifier: "fr_FR")))
    }
}
