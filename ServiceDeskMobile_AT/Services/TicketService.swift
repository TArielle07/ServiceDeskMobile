//
//  TicketService.swift
//  
//
//  Created by Arielle Talabert on 19.10.2026.
//
import Foundation

//Le contrat qui dit qu'un stockage doit savoir charger et sauvegarder des tickts
//Le ViewModel depend de ce protocole
protocol StockageTickets {
    func chargerTickets() -> [Ticket]
    
    @discardableResult
    func sauvegarderTickets(_ tickets: [Ticket]) -> Bool
}

//Le service qui respecte le contrat
struct TicketService: StockageTickets {
    private let store = JSONStore(nomFichier: "tickets.json")
    
    func chargerTickets() -> [Ticket] {
        if let ticketsEnregistres = store.charger([Ticket].self){
            return ticketsEnregistres
        }
        
        let ticketsDemo = DonneesDemo.tickets()
        store.sauvegarder(ticketsDemo)
        return ticketsDemo
    }
    
    @discardableResult
    func sauvegarderTickets(_ tickets: [Ticket]) -> Bool {
        store.sauvegarder(tickets)
    }
    
}
