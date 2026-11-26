//
//  FormulaireTicketViewModel.swift
//  
//
//  Created by Arielle Talabert on 19.10.2026.
//

import Foundation
import Observation

@Observable
final class FormulaireTicketViewModel {
    
    var titre = ""
    var description = ""
    var categorie: CategorieTicket = .materiel
    var priorite: PrioriteTicket = .moyenne
    var statut: StatutTicket = .nouveau
    
    private var ticketExistant: Ticket? = nil
    
    init(ticket: Ticket? = nil) {
        if let ticket {
            ticketExistant = ticket
            titre = ticket.titre
            description = ticket.description
            categorie = ticket.categorie
            priorite = ticket.priorite
            statut = ticket.statut
            
        }
    }
    
    var estModification : Bool {
        ticketExistant != nil
    }
    
    var estValide: Bool{
        !titre.trimmingCharacters(in: .whitespaces).isEmpty
    }
    
    
    func creerTicket() -> Ticket {
        if var ticket = ticketExistant{
            ticket.titre = titre
            ticket.description = description
            ticket.categorie = categorie
            ticket.priorite = priorite
            ticket.statut = statut
            return ticket
            
        }
        
        return Ticket(
            titre: titre,
            description: description,
            categorie: categorie,
            priorite: priorite
        )
    }
}
