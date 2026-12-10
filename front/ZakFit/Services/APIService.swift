//
//  APIService.swift
//  ZakFit
//
//  Created by Canessane Ramya on 08/12/2026.
//

import Foundation

@MainActor
final class APIService {
    static let shared = APIService()
    static let baseURL = URL(string: "http://127.0.0.1:8080")!

    /// Appelé sur un 401 d'une route authentifiée (token expiré ou invalide).
    var onUnauthorized: (() -> Void)?

    private let session = URLSession.shared

    private let encoder: JSONEncoder = {
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        return encoder
    }()

    /// Accepte "date-time" (avec ou sans millisecondes) et "date" seule (AAAA-MM-JJ).
    private let decoder: JSONDecoder = {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .custom { decoder in
            let container = try decoder.singleValueContainer()
            let string = try container.decode(String.self)

            let iso = ISO8601DateFormatter()
            iso.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
            if let date = iso.date(from: string) { return date }
            iso.formatOptions = [.withInternetDateTime]
            if let date = iso.date(from: string) { return date }

            let day = DateFormatter()
            day.locale = Locale(identifier: "en_US_POSIX")
            day.timeZone = TimeZone(identifier: "UTC")
            day.dateFormat = "yyyy-MM-dd"
            if let date = day.date(from: string) { return date }

            throw DecodingError.dataCorruptedError(
                in: container, debugDescription: "Date invalide : \(string)")
        }
        return decoder
    }()

    func request<T: Decodable>(_ path: String,
                               method: HTTPMethod = .get,
                               query: [URLQueryItem] = [],
                               body: (any Encodable)? = nil,
                               requiresAuth: Bool = true) async throws -> T {
        let data = try await perform(path, method: method, query: query,
                                     body: body, requiresAuth: requiresAuth)
        do {
            return try decoder.decode(T.self, from: data)
        } catch {
            throw APIError.decoding(error)
        }
    }
    
    func requestNoContent(_ path: String, method: HTTPMethod) async throws {
        _ = try await perform(path, method: method, query: [], body: nil, requiresAuth: true)
    }

    private func perform(_ path: String, method: HTTPMethod, query: [URLQueryItem],
                         body: (any Encodable)?, requiresAuth: Bool) async throws -> Data {
        guard var components = URLComponents(
            url: Self.baseURL.appendingPathComponent(path),
            resolvingAgainstBaseURL: false) else { throw APIError.invalidURL }
        if !query.isEmpty { components.queryItems = query }
        guard let url = components.url else { throw APIError.invalidURL }

        var request = URLRequest(url: url)
        request.httpMethod = method.rawValue
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        if let body {
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
            request.httpBody = try encoder.encode(body)
        }
        if requiresAuth, let token = KeychainService.read(for: KeychainService.tokenKey) {
            request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }

        let data: Data
        let response: URLResponse
        do {
            (data, response) = try await session.data(for: request)
        } catch {
            throw APIError.network
        }
        guard let http = response as? HTTPURLResponse else { throw APIError.network }

        guard (200..<300).contains(http.statusCode) else {
            if http.statusCode == 401 && requiresAuth { onUnauthorized?() }
            let reason = (try? decoder.decode(ErrorResponse.self, from: data))?.reason
                ?? "Erreur serveur (\(http.statusCode))."
            throw APIError.server(status: http.statusCode, reason: reason)
        }
        return data
    }
}

enum APIError: LocalizedError {
    case invalidURL
    case network
    case server(status: Int, reason: String)
    case decoding(Error)

    var errorDescription: String? {
        switch self {
        case .invalidURL: return "URL invalide."
        case .network: return "Impossible de joindre le serveur. Vérifie ta connexion."
        case .server(_, let reason): return reason
        case .decoding: return "Réponse du serveur illisible."
        }
    }
}

enum HTTPMethod: String {
    case get = "GET", post = "POST", put = "PUT", delete = "DELETE"
}
