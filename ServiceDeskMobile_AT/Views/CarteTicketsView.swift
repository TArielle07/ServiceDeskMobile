//
//  CarteTicketsView.swift
//  ServiceDeskMobile_AT
//
//  Created by Arielle Talabert on 28.11.2026.
//

//  Mode Carte : un marqueur par demande qui a des coordonnées.
//  Toucher un marqueur affiche une fiche avec « Voir le détail ».
//

import SwiftUI
import MapKit

struct CarteTicketsView: View {

    /// Reçues du ViewModel (déjà filtrées et triées) : aucune copie.
    let tickets: [Ticket]

    @State private var camera: MapCameraPosition = .automatic
    @State private var ticketSelectionneId: UUID?

    private var ticketSelectionne: Ticket? {
        tickets.first { $0.id == ticketSelectionneId }
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            Map(position: $camera, selection: $ticketSelectionneId) {
                UserAnnotation()

                ForEach(tickets) { ticket in
                    if let coordonnee = ticket.coordonnee {
                        Marker(
                            ticket.titre,
                            systemImage: ticket.categorie.icone,
                            coordinate: coordonnee
                        )
                        .tint(ticket.statut.couleur)
                        .tag(ticket.id)
                    }
                }
            }
            .mapControls {
                MapUserLocationButton()
            }

            if let ticket = ticketSelectionne {
                ficheInfo(ticket)
            }
        }
    }

    // Petite fiche affichée quand un marqueur est sélectionné
    private func ficheInfo(_ ticket: Ticket) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text(ticket.titre)
                    .font(.headline)
                    .lineLimit(2)

                Spacer()

                Button {
                    ticketSelectionneId = nil
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(.secondary)
                }
            }

            HStack(spacing: 12) {
                Label {
                    Text(ticket.priorite.titre)
                } icon: {
                    Image(systemName: "flag")
                }

                Label {
                    Text(ticket.statut.titre)
                } icon: {
                    Image(systemName: ticket.statut.icone)
                }
                .foregroundStyle(ticket.statut.couleur)
            }
            .font(.subheadline)

            if !ticket.emplacementDescriptif.isEmpty {
                Label(ticket.emplacementDescriptif, systemImage: "building.2")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            // Même destination que la liste : navigationDestination(for: UUID.self)
            NavigationLink(value: ticket.id) {
                Label("carte.voirDetail", systemImage: "info.circle")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
        .background(.regularMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .padding()
    }
}

#Preview {
    NavigationStack {
        CarteTicketsView(tickets: DonneesDemo.tickets(pour: UUID()))
    }
}
