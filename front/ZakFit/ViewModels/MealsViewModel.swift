//
//  MealsViewModel.swift
//  ZakFit
//
//  Created by Canessane Ramya on 09/12/2026.
//

import Foundation

struct MealSection: Identifiable {
    let type: MealType
    let meals: [Meal]

    var id: MealType { type }
    var items: [MealItem] { meals.flatMap { $0.items } }
    var calories: Double { meals.reduce(0) { $0 + $1.totalCalories } }
    var protein: Double { meals.reduce(0) { $0 + $1.totalProtein } }
    var carbs: Double { meals.reduce(0) { $0 + $1.totalCarbs } }
    var fat: Double { meals.reduce(0) { $0 + $1.totalFat } }
}

@Observable
final class MealsViewModel {
    var selectedDate: Date = .now
    var errorMessage: String?

    private(set) var meals: [Meal] = []
    private(set) var goal: Goal?
    private(set) var isLoading = false

    private var foodsByID: [UUID: Food] = [:]

    private let mealService = MealService()
    private let foodService = FoodService()
    private let goalService = GoalService()

    private let displayOrder: [MealType] = [.breakfast, .lunch, .snack, .dinner]

    func load() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }
        do {
            meals = try await mealService.fetchMeals(date: selectedDate)
            let hasUnknownFood = meals.flatMap { $0.items }.contains { foodsByID[$0.foodID] == nil }
            if foodsByID.isEmpty || hasUnknownFood {
                let foods = try await foodService.fetchFoods()
                foodsByID = Dictionary(foods.map { ($0.id, $0) }, uniquingKeysWith: { first, _ in first })
            }
            goal = try await goalService.fetchCurrentGoal()
        } catch {
            if Task.isCancelled { return }
            errorMessage = error.localizedDescription
        }
    }

    // MARK: - Jour affiché

    func changeDay(by days: Int) {
        if let date = Calendar.current.date(byAdding: .day, value: days, to: selectedDate) {
            selectedDate = date
        }
    }

    var dayLabel: String {
        let calendar = Calendar.current
        if calendar.isDateInToday(selectedDate) { return "Aujourd'hui" }
        if calendar.isDateInYesterday(selectedDate) { return "Hier" }
        if calendar.isDateInTomorrow(selectedDate) { return "Demain" }
        let text = selectedDate.formatted(
            .dateTime.weekday(.wide).day().month(.wide).locale(Locale(identifier: "fr_FR")))
        return text.prefix(1).uppercased() + text.dropFirst()
    }

    // MARK: - Données affichées

    var sections: [MealSection] {
        displayOrder.map { type in
            MealSection(type: type, meals: meals.filter { $0.type == type })
        }
    }

    var totalCalories: Double { meals.reduce(0) { $0 + $1.totalCalories } }
    var totalProtein: Double { meals.reduce(0) { $0 + $1.totalProtein } }
    var totalCarbs: Double { meals.reduce(0) { $0 + $1.totalCarbs } }
    var totalFat: Double { meals.reduce(0) { $0 + $1.totalFat } }

    func calories(for item: MealItem) -> Double {
        guard let food = foodsByID[item.foodID] else { return 0 }
        let grams: Double
        switch item.unit {
        case .gram: grams = item.quantity
        case .piece: grams = item.quantity * (food.unitWeight ?? 0)
        }
        return food.caloriesPer100g * grams / 100
    }
    
    func delete(_ section: MealSection) async {
        errorMessage = nil
        do {
            for meal in section.meals {
                try await mealService.delete(id: meal.id)
            }
            await load()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
