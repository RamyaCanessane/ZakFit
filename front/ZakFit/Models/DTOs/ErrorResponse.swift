//
//  ErrorResponse.swift
//  ZakFit
//
//  Created by Canessane Ramya on 08/12/2026.
//

import Foundation

struct ErrorResponse: Decodable {
    let error: Bool
    let reason: String
}
