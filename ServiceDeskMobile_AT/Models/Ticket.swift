//
//  Ticket.swift
//  ServiceDeskMobile
//
//  Créé par Khalil Loghlam.
//  420-249-AH — Projet 1
//

//  Ticket.swift
//  ServiceDeskMobile V2
//
//  Modèle fourni au Projet 1, modifié pour la V2 :
//  + propriétaire (proprietaireId)
//  + localisation (latitude/longitude OU bâtiment/local)
//

import Foundation

/// Demande de support informatique.
struct Ticket: Identifiable, Codable, Hashable {
    let id: UUID
    let proprietaireId: UUID
    var titre: String
    var description: String
    var categorie: CategorieTicket
    var priorite: PrioriteTicket
    var statut: StatutTicket
    let dateCreation: Date

    // V2 : localisation
    var latitude: Double?
    var longitude: Double?
    var batiment: String              
    var local: String

    init(
        id: UUID = UUID(),
        proprietaireId: UUID,
        titre: String,
        description: String,
        categorie: CategorieTicket,
        priorite: PrioriteTicket,
        statut: StatutTicket = .nouveau,
        dateCreation: Date = Date(),
        latitude: Double? = nil,
        longitude: Double? = nil,
        batiment: String = "",
        local: String = ""
    ) {
        self.id = id
        self.proprietaireId = proprietaireId
        self.titre = titre
        self.description = description
        self.categorie = categorie
        self.priorite = priorite
        self.statut = statut
        self.dateCreation = dateCreation
        self.latitude = latitude
        self.longitude = longitude
        self.batiment = batiment
        self.local = local
    }

    /// Vrai si la demande peut être placée sur la carte.
    var aDesCoordonnees: Bool {
        latitude != nil && longitude != nil
    }

    /// "Pavillon A · A-312", ou "" s'il n'y a pas d'emplacement descriptif.
    var emplacementDescriptif: String {
        [batiment, local]
            .map { $0.trimmingCharacters(in: .whitespaces) }
            .filter { !$0.isEmpty }
            .joined(separator: " · ")
    }
}
