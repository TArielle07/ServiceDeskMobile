//
//  TicketService.swift
//  
//
//  Created by Arielle Talabert on 19.10.2026.
//

import Foundation

// Le contrat : un stockage doit savoir charger et sauvegarder des demandes.
protocol StockageTickets {
    func chargerTickets() -> [Ticket]

    @discardableResult
    func sauvegarderTickets(_ tickets: [Ticket]) -> Bool
}

// Seul endroit qui lit et écrit tickets.json (les demandes de TOUS les utilisateurs).
struct TicketService: StockageTickets {
    private let store = JSONStore(nomFichier: "tickets.json")

    /// V2 : fichier absent ou illisible (ex. ancien format du Projet 1) → aucune demande.
    /// Les données de démo sont ajoutées seulement par « Réinitialiser les données ».
    func chargerTickets() -> [Ticket] {
        store.charger([Ticket].self) ?? []
    }

    @discardableResult
    func sauvegarderTickets(_ tickets: [Ticket]) -> Bool {
        store.sauvegarder(tickets)
    }
}
