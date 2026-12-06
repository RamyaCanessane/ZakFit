//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 06/12/2026.
//

import Foundation
import Vapor

struct SessionsByTypeDTO: Content {
    let type: ActivityType
    let sessions: Int
}
