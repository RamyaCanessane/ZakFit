//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 30/11/2026.
//

import Foundation
import Vapor

enum UserGender: String, Codable, CaseIterable {
    case man = "Homme"
    case woman = "Femme"
    case other = "Autre"
}
