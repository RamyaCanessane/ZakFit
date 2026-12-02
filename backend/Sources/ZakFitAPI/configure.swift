import NIOSSL
import Fluent
import FluentMySQLDriver
import Vapor
import Gatekeeper
import JWT

func configure(_ app: Application) async throws {

    app.databases.use(.mysql(
        hostname: "127.0.0.1",
        port: 3306,
        username: "root",
        password: "",
        database: "zakfit",
        tlsConfiguration: nil
    ), as: .mysql)
    
    let corsConfiguration = CORSMiddleware.Configuration(
        allowedOrigin: .all,
        allowedMethods: [.GET, .POST, .PUT, .DELETE, .OPTIONS],
        allowedHeaders: [.accept, .authorization, .contentType, .origin],
        cacheExpiration: 800
    )

    let corsMiddleware = CORSMiddleware(configuration: corsConfiguration)
    app.middleware.use(corsMiddleware, at: .beginning)
    
    app.caches.use(.memory)
    
    app.gatekeeper.config = .init(maxRequests: 100, per: .minute)
    app.middleware.use(GatekeeperMiddleware())
    
    guard let secret = Environment.get("JWT_SECRET") else {
        fatalError("JWT_SECRET manquant dans le fichier .env")
    }
    await app.jwt.keys.add(hmac: HMACKey(from: secret), digestAlgorithm: .sha256)
    
    // Sert les fichiers du dossier Public (Swagger)
    app.middleware.use(FileMiddleware(publicDirectory: app.directory.publicDirectory))
    
    // Encodage et Décodage pour la DATE
    let encoder = JSONEncoder()
    encoder.dateEncodingStrategy = .iso8601
    let decoder = JSONDecoder()
    decoder.dateDecodingStrategy = .iso8601

    ContentConfiguration.global.use(encoder: encoder, for: .json)
    ContentConfiguration.global.use(decoder: decoder, for: .json)

    // register routes
    try routes(app)
    
    app.migrations.add(CreateUser())
    app.migrations.add(CreateFood())
    app.migrations.add(CreateGoal())
    app.migrations.add(CreateActivity())
    app.migrations.add(CreateNotification())
    app.migrations.add(CreateMeal())
    app.migrations.add(CreateMealFood())
}
