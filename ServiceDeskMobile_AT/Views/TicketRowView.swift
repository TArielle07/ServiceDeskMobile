//
//  TicketRowView.swift
//  
//
//  Created by Arielle Talabert on 19.10.2026.
//
import SwiftUI

struct TicketRowView: View {
    let ticket: Ticket
    var body: some View {
        HStack(spacing: 12){
            Image(systemName: ticket.categorie.icone)
                .font(.title2)
                .foregroundStyle(.blue)
            
            VStack(alignment: .leading, spacing: 4){
                Text(ticket.titre).font(.headline)
                
                Text("\(ticket.categorie.libelle) . Priorite: \(ticket.priorite.libelle)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary
                    )
                    
                
                Text(ticket.statut.libelle)
                    .font(.caption)
                    .bold()
                    .foregroundStyle(ticket.statut.couleur)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 2)
                    .background(ticket.statut.couleur.opacity(0.15))
                    .clipShape(Capsule())
            }
            
            Spacer()
        }
        
        .padding(.vertical, 4)
    }
}

#Preview{
    TicketRowView(
        ticket: Ticket(
            titre: "Probleme wifi",
            description: "Le reseau de deconnecte",
            categorie: .reseau,
            priorite: .haute
            
        )
    )
}
 
