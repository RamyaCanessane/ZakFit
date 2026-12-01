//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 01/12/2026.
//

import Foundation

enum NotificationType: String, Codable, CaseIterable {
    case workoutReminder = "Rappel entraînement"
    case weightReminder = "Rappel pesée"
    case motivation = "Motivation"
}
