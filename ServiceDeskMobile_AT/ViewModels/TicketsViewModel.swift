//
//  TicketsViewModel.swift
//  
//
//  Created by Arielle Talabert on 19.10.2026.

//  Les demandes de l'utilisateur connecté : statistiques, recherche,
//  filtre, tri, ajout, modification, suppression, réinitialisation.
//  Une seule collection pour la Liste ET la Carte (source unique de vérité).
//

import Foundation
import Observation

@Observable
final class TicketsViewModel {

    /// Toutes les demandes du fichier (de tous les utilisateurs).
    private var tousLesTickets: [Ticket] = []

    /// L'utilisateur connecté : un ViewModel est créé pour chaque connexion.
    let utilisateurId: UUID

    // Choix de l'utilisateur (s'appliquent à la Liste et à la Carte)
    var recherche = ""
    var filtreStatut: StatutTicket? = nil   // nil = Tous
    var tri: OptionTri = .plusRecent

    private let service = TicketService()

    // Chargement des demandes au démarrage
    init(utilisateurId: UUID) {
        self.utilisateurId = utilisateurId
        tousLesTickets = service.chargerTickets()
    }

    

    /// Seulement SES demandes.
    var tickets: [Ticket] {
        tousLesTickets.filter { $0.proprietaireId == utilisateurId }
    }

    
   

    var nombreTotal: Int {
        tickets.count
    }

    func nombre(pour statut: StatutTicket) -> Int {
        tickets.filter { $0.statut == statut }.count
    }

    

    var ticketsAffiches: [Ticket] {
        var resultat = tickets

        // 1. Recherche (titre ou description, sans tenir compte des majuscules)
        if !recherche.isEmpty {
            resultat = resultat.filter {
                $0.titre.localizedCaseInsensitiveContains(recherche)
                || $0.description.localizedCaseInsensitiveContains(recherche)
            }
        }

        // 2. Filtre par statut
        if let statut = filtreStatut {
            resultat = resultat.filter { $0.statut == statut }
        }

        // 3. Tri
        switch tri {
        case .plusRecent:
            resultat = resultat.sorted { $0.dateCreation > $1.dateCreation }
        case .plusAncien:
            resultat = resultat.sorted { $0.dateCreation < $1.dateCreation }
        case .prioriteCroissante:
            resultat = resultat.sorted { $0.priorite < $1.priorite }
        case .prioriteDecroissante:
            resultat = resultat.sorted { $0.priorite > $1.priorite }
        }

        return resultat
    }

    /// Pour la carte : les MÊMES demandes affichées, mais seulement celles avec coordonnées.
    var ticketsSurCarte: [Ticket] {
        ticketsAffiches.filter { $0.aDesCoordonnees }
    }

    

    func ticket(avecId id: UUID) -> Ticket? {
        tickets.first { $0.id == id }
    }

    func ajouter(_ ticket: Ticket) {
        guard ticket.proprietaireId == utilisateurId else {
            return
        }
        tousLesTickets.append(ticket)
        sauvegarder()
    }

    func modifier(_ ticket: Ticket) {
        guard ticket.proprietaireId == utilisateurId,
              let index = tousLesTickets.firstIndex(where: { $0.id == ticket.id }) else {
            return
        }
        tousLesTickets[index] = ticket
        sauvegarder()
    }

    func supprimer(_ ticket: Ticket) {
        tousLesTickets.removeAll {
            $0.id == ticket.id && $0.proprietaireId == utilisateurId
        }
        sauvegarder()
    }

    /// Remplace SEULEMENT les demandes de l'utilisateur connecté par les données de démo.
    func reinitialiser() {
        tousLesTickets.removeAll { $0.proprietaireId == utilisateurId }
        tousLesTickets.append(contentsOf: DonneesDemo.tickets(pour: utilisateurId))
        recherche = ""
        filtreStatut = nil
        sauvegarder()
    }

    private func sauvegarder() {
        service.sauvegarderTickets(tousLesTickets)
    }
}
