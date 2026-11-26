//
//  DetailTicketView.swift
//  
//
//  Created by Arielle Talabert on 19.10.2026.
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
                Section{
                    Text(ticket.titre)
                        .font(.title2)
                        .bold()

                    Text(ticket.description.isEmpty ? "Aucune description" : ticket.description)
                        .foregroundStyle(.secondary)
                } header: {
                    Text("Ticket")
                }

                Section {
                    LabeledContent("Catégorie", value: ticket.categorie.libelle)
                    LabeledContent("Priorité", value: ticket.priorite.libelle)
                    LabeledContent("Statut", value: ticket.statut.libelle)
                    LabeledContent(
                        "Créé le",
                        value: ticket.dateCreation.formatted(date: .long, time: .shortened)
                    )
                } header: {
                    Text("Informations")
                }

                Section{
                    Button {
                        afficherModification = true
                    } label: {
                        Label("Modifier", systemImage: "pencil")
                    }

                    Button(role: .destructive) {
                        afficherSuppression = true
                    } label: {
                        Label("Supprimer", systemImage: "trash")
                    }
                } header: {
                    Text("Actions")
                }
            }
            .navigationTitle("Détail")
            .navigationBarTitleDisplayMode(.inline)
            .sheet(isPresented: $afficherModification) {
                FormulaireTicketView(ticket: ticket) { ticketModifie in
                    viewModel.modifier(ticketModifie)
                }
            }
            .alert("Supprimer le ticket", isPresented: $afficherSuppression) {
                Button("Annuler", role: .cancel) { }

                Button("Supprimer", role: .destructive) {
                    viewModel.supprimer(ticket)
                    dismiss()   // retour à la liste
                }
            } message: {
                Text("Voulez-vous vraiment supprimer ce ticket ?")
            }

        } else {
            ContentUnavailableView("Ticket introuvable", systemImage: "exclamationmark.triangle")
        }
    }
}

#Preview {
    let viewModel = TicketsViewModel()

    NavigationStack {
        DetailTicketView(
            viewModel: viewModel,
            ticketId: viewModel.tickets.first?.id ?? UUID()
        )
    }
}
