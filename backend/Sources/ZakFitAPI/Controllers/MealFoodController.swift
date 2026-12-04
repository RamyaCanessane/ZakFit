import Fluent
import Vapor

struct MealFoodController: RouteCollection {
    func boot(routes: any RoutesBuilder) throws {
        let mealFoods = routes
            .grouped("meals")
            .grouped(JWTMiddleware())
            .grouped(":mealID", "foods")

        mealFoods.get(use: index)                    // GET /meals/:mealID/foods
        mealFoods.post(use: create)                  // POST /meals/:mealID/foods
        mealFoods.put(":mealFoodID", use: update)    // PUT /meals/:mealID/foods/:mealFoodID
        mealFoods.delete(":mealFoodID", use: delete) // DELETE /meals/:mealID/foods/:mealFoodID
    }

    @Sendable
    func index(req: Request) async throws -> [MealFoodDTO] {
        let payload = try req.auth.require(UserPayload.self)
        let meal = try await requireOwnedMeal(req: req, userID: payload.id)
        let mealID = try meal.requireID()

        let items = try await MealFood.query(on: req.db)
            .filter(\.$meal.$id == mealID)
            .all()

        return try items.map { try $0.toDTO() }
    }

    @Sendable
    func create(req: Request) async throws -> Response {
        let dto = try req.content.decode(CreateMealFoodDTO.self)
        let payload = try req.auth.require(UserPayload.self)
        let meal = try await requireOwnedMeal(req: req, userID: payload.id)
        let mealID = try meal.requireID()

        guard dto.quantity > 0 else {
            throw Abort(.badRequest, reason: "La quantité doit être strictement positive.")
        }

        guard let unitEnum = MealFoodUnit(rawValue: dto.unit) else {
            throw Abort(.badRequest, reason: "Unité invalide (autorisées : g, unité).")
        }

        guard let food = try await Food.find(dto.foodID, on: req.db) else {
            throw Abort(.notFound, reason: "Aliment introuvable.")
        }

        if unitEnum == .piece && food.unitWeight == nil {
            throw Abort(.badRequest, reason: "Cet aliment n'a pas de poids unitaire défini. Utilisez l'unité 'g'.")
        }

        let foodID = try food.requireID()

        let existing = try await MealFood.query(on: req.db)
            .filter(\.$meal.$id == mealID)
            .filter(\.$food.$id == foodID)
            .first()

        if existing != nil {
            throw Abort(.conflict, reason: "Cet aliment est déjà présent dans ce repas.")
        }

        let mealFood = MealFood(
            mealID: mealID,
            foodID: foodID,
            quantity: dto.quantity,
            unit: unitEnum
        )

        try await mealFood.save(on: req.db)
        try await recalculateMealTotals(meal: meal, db: req.db)

        let res = Response(status: .created)
        try res.content.encode(try mealFood.toDTO() as MealFoodDTO)
        return res
    }

    @Sendable
    func update(req: Request) async throws -> MealFoodDTO {
        let dto = try req.content.decode(UpdateMealFoodDTO.self)
        let payload = try req.auth.require(UserPayload.self)
        let meal = try await requireOwnedMeal(req: req, userID: payload.id)
        let mealID = try meal.requireID()

        guard let mealFoodID = req.parameters.get("mealFoodID", as: UUID.self) else {
            throw Abort(.badRequest, reason: "Identifiant invalide.")
        }

        guard let mealFood = try await MealFood.find(mealFoodID, on: req.db) else {
            throw Abort(.notFound, reason: "Ligne repas/aliment introuvable.")
        }

        guard mealFood.$meal.id == mealID else {
            throw Abort(.forbidden, reason: "Cet élément n'appartient pas à ce repas.")
        }

        let targetQuantity = dto.quantity ?? mealFood.quantity
        let targetUnit: MealFoodUnit
        if let unitRaw = dto.unit {
            guard let parsedUnit = MealFoodUnit(rawValue: unitRaw) else {
                throw Abort(.badRequest, reason: "Unité invalide (autorisées : g, unité).")
            }
            targetUnit = parsedUnit
        } else {
            targetUnit = mealFood.unit
        }

        guard targetQuantity > 0 else {
            throw Abort(.badRequest, reason: "La quantité doit être strictement positive.")
        }

        if targetUnit == .piece {
            guard let food = try await Food.find(mealFood.$food.id, on: req.db) else {
                throw Abort(.notFound, reason: "Aliment introuvable.")
            }
            if food.unitWeight == nil {
                throw Abort(.badRequest, reason: "Cet aliment n'a pas de poids unitaire défini. Utilisez l'unité 'g'.")
            }
        }

        mealFood.quantity = targetQuantity
        mealFood.unit = targetUnit

        try await mealFood.save(on: req.db)
        try await recalculateMealTotals(meal: meal, db: req.db)

        return try mealFood.toDTO()
    }

    @Sendable
    func delete(req: Request) async throws -> HTTPStatus {
        let payload = try req.auth.require(UserPayload.self)
        let meal = try await requireOwnedMeal(req: req, userID: payload.id)
        let mealID = try meal.requireID()

        guard let mealFoodID = req.parameters.get("mealFoodID", as: UUID.self) else {
            throw Abort(.badRequest, reason: "Identifiant invalide.")
        }

        guard let mealFood = try await MealFood.find(mealFoodID, on: req.db) else {
            throw Abort(.notFound, reason: "Ligne repas/aliment introuvable.")
        }

        guard mealFood.$meal.id == mealID else {
            throw Abort(.forbidden, reason: "Cet élément n'appartient pas à ce repas.")
        }

        try await mealFood.delete(on: req.db)
        try await recalculateMealTotals(meal: meal, db: req.db)

        return .noContent
    }
    
    // Helpers

    private func requireOwnedMeal(req: Request, userID: UUID) async throws -> Meal {
        guard let mealID = req.parameters.get("mealID", as: UUID.self) else {
            throw Abort(.badRequest, reason: "Identifiant de repas invalide.")
        }

        guard let meal = try await Meal.find(mealID, on: req.db) else {
            throw Abort(.notFound, reason: "Repas introuvable.")
        }

        guard meal.$user.id == userID else {
            throw Abort(.forbidden, reason: "Accès interdit à ce repas.")
        }

        return meal
    }

    private func recalculateMealTotals(meal: Meal, db: any Database) async throws {
        let mealID = try meal.requireID()
        let links = try await MealFood.query(on: db)
            .filter(\.$meal.$id == mealID)
            .with(\.$food)
            .all()

        var totalCalories = 0.0
        var totalProtein = 0.0
        var totalCarbs = 0.0
        var totalFat = 0.0

        for item in links {
            let grams: Double
            switch item.unit {
            case .gram:
                grams = item.quantity
            case .piece:
                guard let unitWeight = item.food.unitWeight else {
                    throw Abort(.badRequest, reason: "Poids unitaire manquant pour l'aliment '\(item.food.name)'.")
                }
                grams = item.quantity * unitWeight
            }

            let factor = grams / 100.0
            totalCalories += item.food.caloriesPer100g * factor
            totalProtein += item.food.proteinPer100g * factor
            totalCarbs += item.food.carbsPer100g * factor
            totalFat += item.food.fatPer100g * factor
        }

        meal.totalCalories = totalCalories
        meal.totalProtein = totalProtein
        meal.totalCarbs = totalCarbs
        meal.totalFat = totalFat
        
        try await meal.save(on: db)
    }
}
