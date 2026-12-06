import Fluent
import Vapor

func routes(_ app: Application) throws {
    try app.register(collection: UserController())
    try app.register(collection: FoodController())
    try app.register(collection: GoalController())
    try app.register(collection: MealController())
    try app.register(collection: MealFoodController())
    try app.register(collection: ActivityController())
    try app.register(collection: NotificationController())
    try app.register(collection: DashboardController())
}
