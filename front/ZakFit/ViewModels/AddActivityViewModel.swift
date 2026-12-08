//
//  AddActivityViewModel.swift
//  ZakFit
//
//  Created by Canessane Ramya on 08/12/2026.
//

import Foundation
import Observation

@MainActor
@Observable
final class AddActivityViewModel {
    var type: ActivityType = .cardio
    var duration = ""
    var calories = ""
    var isLoading = false
    var errorMessage: String?

    private let service = ActivityService()

    // Renvoie true si l'activité est enregistrée.
    func save() async -> Bool {
        errorMessage = nil
        guard let minutes = Int(duration.trimmingCharacters(in: .whitespaces)) else {
            errorMessage = "Saisis la durée en minutes."
            return false
        }
        var kcal: Int?
        let kcalText = calories.trimmingCharacters(in: .whitespaces)
        if !kcalText.isEmpty {
            guard let value = Int(kcalText) else {
                errorMessage = "Calories invalides."
                return false
            }
            kcal = value
        }

        isLoading = true
        defer { isLoading = false }
        do {
            try await service.create(type: type, duration: minutes, caloriesBurned: kcal)
            return true
        } catch {
            errorMessage = error.localizedDescription
            return false
        }
    }
}
