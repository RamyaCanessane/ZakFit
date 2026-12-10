//
//  ProfileViewModel.swift
//  ZakFit
//
//  Created by Canessane Ramya on 10/12/2026.
//

import Foundation

@Observable
final class ProfileViewModel {
    private(set) var user: UserResponse?
    private(set) var isSaving = false
    var errorMessage: String?
    var formError: String?
    
    var firstname = ""
    var lastname = ""
    var email = ""
    var height = ""
    var weight = ""
    var dietPreference = ""
    var healthGoal: UserHealthGoal?

    private let service = ProfileService()

    func load() async {
        errorMessage = nil
        do {
            user = try await service.fetchProfile()
        } catch {
            if Task.isCancelled { return }
            errorMessage = error.localizedDescription
        }
    }

    func prepareForm() {
        guard let user else { return }
        firstname = user.firstname
        lastname = user.lastname
        email = user.email
        height = user.height.map { String($0) } ?? ""
        weight = user.weight.map { Display.quantity($0) } ?? ""
        dietPreference = user.dietPreference ?? ""
        healthGoal = user.healthGoal
        formError = nil
    }

    func save() async -> Bool {
        formError = nil

        var heightValue: Int?
        let heightText = height.trimmingCharacters(in: .whitespaces)
        if !heightText.isEmpty {
            guard let value = Int(heightText) else {
                formError = "La taille doit être un nombre entier (en cm)."
                return false
            }
            heightValue = value
        }

        var weightValue: Double?
        let weightText = weight.trimmingCharacters(in: .whitespaces)
            .replacingOccurrences(of: ",", with: ".")
        if !weightText.isEmpty {
            guard let value = Double(weightText) else {
                formError = "Le poids doit être un nombre (en kg)."
                return false
            }
            weightValue = value
        }

        isSaving = true
        defer { isSaving = false }
        do {
            user = try await service.update(UpdateUserProfileRequest(
                lastname: lastname.trimmingCharacters(in: .whitespaces),
                firstname: firstname.trimmingCharacters(in: .whitespaces),
                email: email.trimmingCharacters(in: .whitespaces),
                height: heightValue,
                weight: weightValue,
                healthGoal: healthGoal,
                dietPreference: dietPreference.trimmingCharacters(in: .whitespaces)))
            return true
        } catch {
            formError = error.localizedDescription
            return false
        }
    }

    var initials: String {
        let first = user?.firstname.first.map(String.init) ?? ""
        let last = user?.lastname.first.map(String.init) ?? ""
        return (first + last).uppercased()
    }

    var fullName: String {
        guard let user else { return "" }
        return "\(user.firstname) \(user.lastname)"
    }

    var heightText: String { user?.height.map { "\($0) cm" } ?? "Non renseignée" }
    var weightText: String { user?.weight.map { "\(Display.quantity($0)) kg" } ?? "Non renseigné" }
    var healthGoalText: String { user?.healthGoal?.label ?? "Non défini" }
    
    var dietText: String {
        let text = user?.dietPreference?.trimmingCharacters(in: .whitespaces) ?? ""
        return text.isEmpty ? "Non renseignées" : text
    }
}
