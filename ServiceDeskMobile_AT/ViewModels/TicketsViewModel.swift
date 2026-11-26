//
//  TicketsViewModel.swift
//  
//
//  Created by Arielle Talabert on 19.10.2026.
//
import Foundation
import Observation

@Observable
final class TicketsViewModel {
    
    private(set) var tickets: [Ticket] = []
    
    var recherche = ""
    var filtreStatut: StatutTicket? = nil
    var tri: OptionTri = .plusRecent
    
    private let service = TicketService()
    
    init() {
        tickets = service.chargerTickets()
    }
    
    var nombreTotal: Int{
        tickets.count
    }
    
    func nombre(pour statut: StatutTicket) -> Int{
        tickets.filter {
            $0.statut == statut
        }.count
    }
    
    var ticketsAffiches: [Ticket] {
        var resultat = tickets
        if !recherche.isEmpty {
            resultat = resultat.filter {
                $0.titre.localizedCaseInsensitiveContains(recherche) || $0.description.localizedCaseInsensitiveContains(recherche)
            }
        }
        
        if let statut = filtreStatut {
            resultat = resultat.filter {
                $0.statut == statut
            }
        }
        
        
        switch tri {
        case .plusRecent: resultat = resultat.sorted {
            $0.dateCreation > $1.dateCreation
        }
        case .plusAncien: resultat = resultat.sorted {
            $0.dateCreation < $1.dateCreation
        }
        case .prioriteCroissante: resultat = resultat.sorted {
            $0.priorite < $1.priorite
        }
        case .prioriteDecroissante: resultat = resultat.sorted {
            $0.priorite > $1.priorite
        }
        }
         
            return resultat
    }
        
    
        
        
    func ticket(avecId id: UUID) -> Ticket? {
        tickets.first { $0.id == id }
    }
        
    func ajouter(_ ticket: Ticket) {
        tickets.append(ticket)
        sauvegarder()
    }
        
    func modifier(_ ticket: Ticket) {
        if let index = tickets.firstIndex(where: {
            $0.id == ticket.id }) {
            tickets[index] = ticket
            sauvegarder()
        }
    }
        
    func supprimer(_ ticket: Ticket) {
        tickets.removeAll {
            $0.id == ticket.id
        }
        sauvegarder()
    }
        
    func reinitialiser() {
        tickets = DonneesDemo.tickets()
        sauvegarder()
    }
        
    private func sauvegarder() {
        service.sauvegarderTickets(tickets)
    }
    
}
