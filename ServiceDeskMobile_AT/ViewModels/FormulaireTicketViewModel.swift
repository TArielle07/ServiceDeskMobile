//
//  FormulaireTicketViewModel.swift
//  
//
//  Created by Arielle Talabert on 19.10.2026.
//

//Etat du formulaire (create ou update) + localisation
import Foundation
import Observation

@Observable
final class FormulaireTicketViewModel {

    var titre = ""
    var description = ""
    var categorie: CategorieTicket = .materiel
    var priorite: PrioriteTicket = .moyenne
    var statut: StatutTicket = .nouveau

    // V2 : emplacement descriptif
    var batiment = ""
    var local = ""

    /// Le service de localisation de ce formulaire (Core Location reste dans le service).
    let localisation = LocationService()

    private let proprietaireId: UUID
    private var ticketExistant: Ticket? = nil
    private var latitudeExistante: Double? = nil
    private var longitudeExistante: Double? = nil

    // ticket = nil : création ; sinon : modification avec les valeurs courantes
    init(proprietaireId: UUID, ticket: Ticket? = nil) {
        self.proprietaireId = proprietaireId

        if let ticket {
            ticketExistant = ticket
            titre = ticket.titre
            description = ticket.description
            categorie = ticket.categorie
            priorite = ticket.priorite
            statut = ticket.statut
            batiment = ticket.batiment
            local = ticket.local
            latitudeExistante = ticket.latitude
            longitudeExistante = ticket.longitude
        }
    }

    var estModification: Bool {
        ticketExistant != nil
    }

    // MARK: - Localisation

    /// La NOUVELLE position si on vient d'en obtenir une, sinon celle déjà enregistrée.
    var latitude: Double? {
        localisation.latitude ?? latitudeExistante
    }

    var longitude: Double? {
        localisation.longitude ?? longitudeExistante
    }

    var aDesCoordonnees: Bool {
        latitude != nil && longitude != nil
    }

    /// À la création, on essaie tout de suite d'utiliser la position actuelle.
    func demarrer() {
        if !estModification {
            localisation.demanderPosition()
        }
    }

    /// Bouton « Utiliser ma position actuelle » (création ET modification).
    func utiliserPositionActuelle() {
        localisation.demanderPosition()
    }

    // MARK: - Validation (règles métier)

    var titreValide: Bool {
        !nettoyer(titre).isEmpty
    }

    /// Règle : coordonnées OU emplacement descriptif, jamais aucun des deux.
    var localisationValide: Bool {
        aDesCoordonnees || !nettoyer(batiment).isEmpty || !nettoyer(local).isEmpty
    }

    var estValide: Bool {
        titreValide && localisationValide
    }

    // MARK: - Création du ticket

    func creerTicket() -> Ticket {
        if var ticket = ticketExistant {
            // Modification : on garde l'id, le propriétaire et la date de création
            ticket.titre = nettoyer(titre)
            ticket.description = description
            ticket.categorie = categorie
            ticket.priorite = priorite
            ticket.statut = statut
            ticket.latitude = latitude
            ticket.longitude = longitude
            ticket.batiment = nettoyer(batiment)
            ticket.local = nettoyer(local)
            return ticket
        }

        // Création : associée automatiquement à l'utilisateur connecté
        return Ticket(
            proprietaireId: proprietaireId,
            titre: nettoyer(titre),
            description: description,
            categorie: categorie,
            priorite: priorite,
            latitude: latitude,
            longitude: longitude,
            batiment: nettoyer(batiment),
            local: nettoyer(local)
        )
    }

    private func nettoyer(_ texte: String) -> String {
        texte.trimmingCharacters(in: .whitespacesAndNewlines)
    }
}
