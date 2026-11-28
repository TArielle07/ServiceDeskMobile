//
//  UtilisateurService.swift
//  ServiceDeskMobile_AT
//
//  Created by Arielle Talabert on 28.11.2026.
//

import Foundation

// Seul endroit qui lit et écrit utilisateurs.json (les comptes).
struct UtilisateurService {
    private let store = JSONStore(nomFichier: "utilisateurs.json")

    /// Fichier absent ou illisible → aucun compte (pas de plantage).
    func charger() -> [Utilisateur] {
        store.charger([Utilisateur].self) ?? []
    }

    @discardableResult
    func sauvegarder(_ utilisateurs: [Utilisateur]) -> Bool {
        store.sauvegarder(utilisateurs)
    }
}
