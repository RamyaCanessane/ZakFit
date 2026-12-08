//
//  ActivityTypeStyle.swift
//  ZakFit
//
//  Created by Canessane Ramya on 08/12/2026.
//

import Foundation
import SwiftUI

extension ActivityType {
    var symbolName: String {
        switch self {
        case .cardio: return "waveform.path.ecg"
        case .strength: return "dumbbell.fill"
        case .yoga: return "leaf.fill"
        case .walking: return "shoeprints.fill"
        }
    }

    var backgroundColor: Color {
        switch self {
        case .cardio: return .bgCardio
        case .strength: return .bgStrength
        case .yoga: return .bgYoga
        case .walking: return .bgWalk
        }
    }

    var borderColor: Color {
        switch self {
        case .cardio: return .borderCardio
        case .strength: return .borderStrength
        case .yoga: return .borderYoga
        case .walking: return .borderWalk
        }
    }

    var symbolColor: Color {
        switch self {
        case .cardio: return .symbolColorCardio
        case .strength: return .symbolColorStrength
        case .yoga: return .symbolColorYoga
        case .walking: return .symbolColorWalk
        }
    }
}
