//
//  File.swift
//  ZakFitAPI
//
//  Created by Canessane Ramya on 30/11/2026.
//

import Foundation
import Vapor
import Fluent

final class User: Model, Content, @unchecked Sendable {
    static let schema = "users"
    
    @ID(key: .id)
    var id: UUID?
    
    @Field(key: "lastname_user")
    var lastname: String
    
    @Field(key: "firstname_user")
    var firstname: String
    
    @Field(key: "email_user")
    var email: String
    
    @Field(key: "passwordHash_user")
    var passwordHash: String
    
    @OptionalField(key: "birthdate_user")
    var birthdate: Date?
    
    @OptionalField(key: "gender_user")
    var gender: UserGender?
    
    @OptionalField(key: "height_user")
    var height: Int?
    
    @OptionalField(key: "weight_user")
    var weight: Double?
    
    @OptionalField(key: "healthGoal_user")
    var healthGoal: UserHealthGoal?
    
    @OptionalField(key: "dietPreference_user")
    var dietPreference: String?
    
    @Timestamp(key: "createdAt_user", on: .create)
    var createdAt: Date?
    
    init() {}
    
    init(
        id: UUID? = nil,
        lastname: String,
        firstname: String,
        email: String,
        passwordHash: String,
        birthdate: Date? = nil,
        gender: UserGender? = nil,
        height: Int? = nil,
        weight: Double? = nil,
        healthGoal: UserHealthGoal? = nil,
        dietPreference: String? = nil
    ) {
        self.id = id
        self.lastname = lastname
        self.firstname = firstname
        self.email = email
        self.passwordHash = passwordHash
        self.birthdate = birthdate
        self.gender = gender
        self.height = height
        self.weight = weight
        self.healthGoal = healthGoal
        self.dietPreference = dietPreference
    }
}

