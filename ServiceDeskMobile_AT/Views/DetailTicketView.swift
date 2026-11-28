//
//  DetailTicketView.swift
//  
//
//  Created by Arielle Talabert on 19.10.2026.
//
//  Même vue de détail depuis la Liste et depuis la Carte.
//

import SwiftUI

struct DetailTicketView: View {

    let viewModel: TicketsViewModel
    let ticketId: UUID

    @Environment(\.dismiss) private var dismiss

    @State private var afficherModification = false
    @State private var afficherSuppression = false

    var body: some View {

        // On relit toujours le ticket dans le ViewModel (source unique de vérité)
        if let ticket = viewModel.ticket(avecId: ticketId) {

            List {
                Section {
                    Text(ticket.titre)
                        .font(.title2)
                        .bold()

                    if ticket.description.isEmpty {
                        Text("detail.aucuneDescription")
                            .foregroundStyle(.secondary)
                    } else {
                        Text(ticket.description)
                            .foregroundStyle(.secondary)
                    }
                } header: {
                    Text("detail.section.demande")
                }

                Section {
                    LabeledContent("champ.categorie") {
                        Text(ticket.categorie.titre)
                    }
                    LabeledContent("champ.priorite") {
                        Text(ticket.priorite.titre)
                    }
                    LabeledContent("champ.statut") {
                        Text(ticket.statut.titre)
                            .foregroundStyle(ticket.statut.couleur)
                    }
                    LabeledContent("detail.creeLe") {
                        Text(
                            ticket.dateCreation,
                            format: .dateTime.day().month().year().hour().minute()
                        )
                    }
                } header: {
                    Text("detail.section.informations")
                }

                // V2 : localisation (coordonnées et/ou emplacement descriptif)
                Section {
                    if let latitude = ticket.latitude, let longitude = ticket.longitude {
                        LabeledContent("champ.latitude") {
                            Text(latitude, format: .number.precision(.fractionLength(5)))
                        }
                        LabeledContent("champ.longitude") {
                            Text(longitude, format: .number.precision(.fractionLength(5)))
                        }
                    }

                    if !ticket.emplacementDescriptif.isEmpty {
                        LabeledContent("detail.emplacement", value: ticket.emplacementDescriptif)
                    }
                } header: {
                    Text("formulaire.section.localisation")
                }

                Section {
                    Button {
                        afficherModification = true
                    } label: {
                        Label("bouton.modifier", systemImage: "pencil")
                    }

                    Button(role: .destructive) {
                        afficherSuppression = true
                    } label: {
                        Label("bouton.supprimer", systemImage: "trash")
                    }
                } header: {
                    Text("detail.section.actions")
                }
            }
            .navigationTitle("detail.titre")
            .navigationBarTitleDisplayMode(.inline)
            .sheet(isPresented: $afficherModification) {
                FormulaireTicketView(
                    proprietaireId: viewModel.utilisateurId,
                    ticket: ticket
                ) { ticketModifie in
                    viewModel.modifier(ticketModifie)
                }
            }
            .alert("alerte.supprimer.titre", isPresented: $afficherSuppression) {
                Button("bouton.annuler", role: .cancel) { }

                Button("bouton.supprimer", role: .destructive) {
                    viewModel.supprimer(ticket)
                    dismiss()   // retour à la liste (ou à la carte)
                }
            } message: {
                Text("alerte.supprimer.message")
            }

        } else {
            ContentUnavailableView("detail.introuvable", systemImage: "exclamationmark.triangle")
        }
    }
}

#Preview {
    let viewModel = TicketsViewModel(utilisateurId: UUID())

    NavigationStack {
        DetailTicketView(
            viewModel: viewModel,
            ticketId: viewModel.tickets.first?.id ?? UUID()
        )
    }
}
              
