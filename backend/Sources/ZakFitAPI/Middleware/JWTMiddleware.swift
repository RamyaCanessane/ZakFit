//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 01/12/2026.
//

import Foundation
import Vapor
import JWT

struct JWTMiddleware: AsyncMiddleware {
    func respond(to request: Request, chainingTo next: any AsyncResponder) async throws -> Response {
        guard let token = request.headers.bearerAuthorization?.token else {
            throw Abort(.unauthorized, reason: "Token manquant.")
        }

        let payload: UserPayload
        do {
            payload = try await request.jwt.verify(token, as: UserPayload.self)
        } catch {
            throw Abort(.unauthorized, reason: "Token invalide ou expiré.")
        }

        request.auth.login(payload)
        return try await next.respond(to: request)
    }
}
