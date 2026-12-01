//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 01/12/2026.
//

import Foundation
import Vapor
import Fluent

struct UserController: RouteCollection {
    func boot(routes: any RoutesBuilder) throws {
        let users = routes.grouped("users")
        users.post(use: create) // POST /users
        users.post("login", use: login) // POST users/login
        
        let protected = users.grouped(JWTMiddleware())
        protected.get("profile", use: profile) // GET users/profile
    }
    
    @Sendable
    func create(req: Request) async throws -> Response {
        try CreateUserDTO.validate(content: req)
        let dto = try req.content.decode(CreateUserDTO.self)

        let existingUser = try await User.query(on: req.db)
            .filter(\.$email == dto.email)
            .first()
        guard existingUser == nil else {
            throw Abort(.conflict, reason: "Un compte existe déjà avec cet email.")
        }

        // Hachage Bcrypt
        let passwordHash = try await req.password.async.hash(dto.password)
        let user = dto.toModel(passwordHash: passwordHash)
        try await user.save(on: req.db)

        return try await user.toDTO().encodeResponse(status: .created, for: req)
    }
    
    @Sendable
    func login(req: Request) async throws -> TokenResponseDTO {
        try LoginRequestDTO.validate(content: req)
        let dto = try req.content.decode(LoginRequestDTO.self)

        guard let user = try await User.query(on: req.db)
            .filter(\.$email == dto.email)
            .first() else {
            throw Abort(.unauthorized, reason: "Email ou mot de passe incorrect.") // l'utilisateur n'existe pas
        }

        guard try await req.password.async.verify(dto.password, created: user.passwordHash) else {
            throw Abort(.unauthorized, reason: "Email ou mot de passe incorrect.") // mot de passe incorrect
        }

        let payload = UserPayload(id: try user.requireID())
        let token = try await req.jwt.sign(payload)
        return TokenResponseDTO(token: token)
    }
    
    @Sendable
    func profile(req: Request) async throws -> UserDTO {
        let payload = try req.auth.require(UserPayload.self)

        guard let user = try await User.find(payload.id, on: req.db) else {
            throw Abort(.unauthorized, reason: "Utilisateur introuvable.")
        }
        return try user.toDTO()
    }
}
