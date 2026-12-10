//
//  CustomFoodViewModel.swift
//  ZakFit
//
//  Created by Canessane Ramya on 10/12/2026.
//

import Foundation

@Observable
final class CustomFoodViewModel {
    var name = ""
    var calories = ""
    var protein = ""
    var carbs = ""
    var fat = ""
    var isLoading = false
    var errorMessage: String?

    private let service = FoodService()

    // Renvoie l'aliment créé, ou nil en cas d'erreur.
    func save() async -> Food? {
        errorMessage = nil
        guard let kcal = number(calories), let p = number(protein),
              let c = number(carbs), let f = number(fat) else {
            errorMessage = "Les valeurs nutritionnelles doivent être des nombres."
            return nil
        }

        isLoading = true
        defer { isLoading = false }
        do {
            return try await service.create(
                name: name.trimmingCharacters(in: .whitespaces),
                calories: kcal, protein: p, carbs: c, fat: f)
        } catch {
            errorMessage = error.localizedDescription
            return nil
        }
    }

    private func number(_ text: String) -> Double? {
        let clean = text.trimmingCharacters(in: .whitespaces)
            .replacingOccurrences(of: ",", with: ".")
        return clean.isEmpty ? 0 : Double(clean)
    }
}
