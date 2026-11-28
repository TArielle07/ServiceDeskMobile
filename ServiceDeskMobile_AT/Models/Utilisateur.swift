//
//  Utilisateur.swift
//  ServiceDeskMobile_AT
//
//  Created by Arielle Talabert on 28.11.2026.
//

import Foundation

// Un compte utilisateur, enregistré dans utilisateurs.json.
// Struct (type valeur) : ce sont des données simples, sans comportement partagé.
struct Utilisateur: Identifiable, Codable, Hashable {
    let id: UUID
    var prenom: String
    var nom: String
    let courriel: String
    var motDePasse: String    

    init(
        id: UUID = UUID(),
        prenom: String,
        nom: String,
        courriel: String,
        motDePasse: String
    ) {
        self.id = id
        self.prenom = prenom
        self.nom = nom
        self.courriel = courriel
        self.motDePasse = motDePasse
    }

    // Propriété calculée : "Sarah Tremblay"
    var nomComplet: String {
        "\(prenom) \(nom)"
    }

    /// Utilisateur fictif pour les #Preview seulement.
    static let exemple = Utilisateur(
        prenom: "Sarah",
        nom: "Tremblay",
        courriel: "sarah@exemple.com",
        motDePasse: "1234"
    )
}
