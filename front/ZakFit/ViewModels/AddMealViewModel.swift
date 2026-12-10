//
//  AddMealViewModel.swift
//  ZakFit
//
//  Created by Canessane Ramya on 10/12/2026.
//

import Foundation

struct DraftMealItem: Identifiable {
    let food: Food
    var quantityText: String
    var unit: MealFoodUnit

    var id: UUID { food.id }

    // Accepte "1,5" comme "1.5".
    var quantity: Double? {
        Double(quantityText.replacingOccurrences(of: ",", with: "."))
    }
}

@Observable
final class AddMealViewModel {
    var type: MealType = .lunch
    var searchText = ""
    var items: [DraftMealItem] = []
    var isLoading = false
    var errorMessage: String?

    let date: Date
    private(set) var foods: [Food] = []

    private let foodService = FoodService()
    private let mealService = MealService()

    /// Ordre de la maquette.
    let typeOrder: [MealType] = [.breakfast, .lunch, .snack, .dinner]

    init(date: Date) {
        self.date = date
    }

    func loadFoods() async {
        do {
            foods = try await foodService.fetchFoods()
        } catch {
            if Task.isCancelled { return }
            errorMessage = error.localizedDescription
        }
    }

    // MARK: - Recherche

    var searchResults: [Food] {
        let text = searchText.trimmingCharacters(in: .whitespaces)
        let list = text.isEmpty ? foods : foods.filter { $0.name.localizedStandardContains(text) }
        return Array(list.prefix(8))
    }

    func isAdded(_ food: Food) -> Bool {
        items.contains { $0.food.id == food.id }
    }

    func add(_ food: Food) {
        guard !isAdded(food) else { return }
        items.append(DraftMealItem(food: food, quantityText: "100", unit: .gram))
    }

    func remove(_ item: DraftMealItem) {
        items.removeAll { $0.id == item.id }
    }

    // MARK: - Totaux (même formule que le serveur)

    private func grams(of item: DraftMealItem) -> Double {
        let quantity = item.quantity ?? 0
        switch item.unit {
        case .gram: return quantity
        case .piece: return quantity * (item.food.unitWeight ?? 0)
        }
    }

    func calories(of item: DraftMealItem) -> Double {
        item.food.caloriesPer100g * grams(of: item) / 100
    }

    var totalCalories: Double { items.reduce(0) { $0 + calories(of: $1) } }
    var totalProtein: Double { items.reduce(0) { $0 + $1.food.proteinPer100g * grams(of: $1) / 100 } }
    var totalCarbs: Double { items.reduce(0) { $0 + $1.food.carbsPer100g * grams(of: $1) / 100 } }
    var totalFat: Double { items.reduce(0) { $0 + $1.food.fatPer100g * grams(of: $1) / 100 } }

    // MARK: - Enregistrement

    /// Renvoie true si le repas est enregistré.
    func save() async -> Bool {
        errorMessage = nil
        guard !items.isEmpty else {
            errorMessage = "Ajoute au moins un aliment."
            return false
        }
        var requests: [MealItemRequest] = []
        for item in items {
            guard let quantity = item.quantity else {
                errorMessage = "Quantité invalide pour « \(item.food.name) »."
                return false
            }
            requests.append(MealItemRequest(foodID: item.food.id, quantity: quantity, unit: item.unit))
        }

        isLoading = true
        defer { isLoading = false }
        do {
            try await mealService.create(type: type, date: date, items: requests)
            return true
        } catch {
            errorMessage = error.localizedDescription
            return false
        }
    }
    
    func addCustomFood(_ food: Food) {
        foods.insert(food, at: 0)
        add(food)
    }
}
