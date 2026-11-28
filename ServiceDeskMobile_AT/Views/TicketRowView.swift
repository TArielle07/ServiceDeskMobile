//
//  TicketRowView.swift
//  
//
//  Created by Arielle Talabert on 19.10.2026.
//
// Une ligne de la liste : titre, catégorie, priorité, statut + bâtiment/local.
//

import SwiftUI

struct TicketRowView: View {
    let ticket: Ticket

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: ticket.categorie.icone)
                .font(.title2)
                .foregroundStyle(.blue)

            VStack(alignment: .leading, spacing: 4) {
                Text(ticket.titre)
                    .font(.headline)

                // « Réseau · Priorité : Haute » (chaque morceau est traduit)
                HStack(spacing: 4) {
                    Text(ticket.categorie.titre)
                    Text(verbatim: "·")
                    Text("liste.priorite")
                    Text(ticket.priorite.titre)
                }
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .lineLimit(1)

                HStack(spacing: 8) {
                    Text(ticket.statut.titre)
                        .font(.caption)
                        .bold()
                        .foregroundStyle(ticket.statut.couleur)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(ticket.statut.couleur.opacity(0.15))
                        .clipShape(Capsule())

                    emplacement
                }
            }

            Spacer()
        }
        .padding(.vertical, 4)
    }

    // V2 : bâtiment/local s'ils existent, sinon une petite icône « position GPS »
    @ViewBuilder
    private var emplacement: some View {
        if !ticket.emplacementDescriptif.isEmpty {
            Label(ticket.emplacementDescriptif, systemImage: "building.2")
                .font(.caption)
                .foregroundStyle(.secondary)
                .lineLimit(1)
        } else if ticket.aDesCoordonnees {
            Label("liste.positionGPS", systemImage: "location.fill")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    TicketRowView(ticket: DonneesDemo.tickets(pour: UUID())[0])
}
