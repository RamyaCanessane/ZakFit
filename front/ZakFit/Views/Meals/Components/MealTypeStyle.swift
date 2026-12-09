//
//  MealTypeStyle.swift
//  ZakFit
//
//  Created by Canessane Ramya on 09/12/2026.
//

import Foundation

extension MealType {
    var symbolName: String {
        switch self {
        case .breakfast: return "cup.and.saucer"
        case .lunch: return "sun.max"
        case .snack: return "carrot"
        case .dinner: return "moon"
        }
    }
}
