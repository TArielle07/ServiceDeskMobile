//
//  ListeTicketsView.swift
//  
//
//  Created by Arielle Talabert on 19.10.2026.
//  Section Demandes : Picker segmenté Liste / Carte, filtre, tri, recherche.
//  Les deux modes utilisent la MÊME collection du ViewModel.
//

import SwiftUI

struct ListeTicketsView: View {

    // @Bindable : pour lier $viewModel.recherche, $viewModel.filtreStatut, $viewModel.tri
    @Bindable var viewModel: TicketsViewModel

    // État d'écran seulement (pas conservé entre deux lancements) → @State
    @State private var modeAffichage: ModeAffichage = .liste
    @State private var afficherAjout = false

    // Interaction tactile : suppression rapide par balayage, avec confirmation
    @State private var ticketASupprimer: Ticket?
    @State private var afficherConfirmationSuppression = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                barreDeControle

                if modeAffichage == .liste {
                    liste
                } else {
                    CarteTicketsView(tickets: viewModel.ticketsSurCarte)
                }
            }
            .navigationTitle("onglet.demandes")
            .searchable(text: $viewModel.recherche, prompt: Text("recherche.invite"))
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        afficherAjout = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .navigationDestination(for: UUID.self) { id in
                DetailTicketView(viewModel: viewModel, ticketId: id)
            }
            .sheet(isPresented: $afficherAjout) {
                FormulaireTicketView(proprietaireId: viewModel.utilisateurId) { ticket in
                    viewModel.ajouter(ticket)
                }
            }
            .alert("alerte.supprimer.titre", isPresented: $afficherConfirmationSuppression) {
                Button("bouton.annuler", role: .cancel) {
                    ticketASupprimer = nil
                }.tint(.red)
                Button("bouton.supprimer", role: .destructive) {
                    supprimerTicketChoisi()
                }
            } message: {
                Text("alerte.supprimer.message")
            }
        }
    }



    private var barreDeControle: some View {
        VStack(spacing: 8) {
            Picker("demandes.mode", selection: $modeAffichage) {
                ForEach(ModeAffichage.allCases) { mode in
                    Text(mode.titre)
                        .tag(mode)
                }
            }
            .pickerStyle(.segmented)

            HStack {
                Image(systemName: "line.3.horizontal.decrease.circle")
                    .foregroundStyle(.secondary)

                Picker("filtre.statut", selection: $viewModel.filtreStatut) {
                    Text("filtre.tous")
                        .tag(StatutTicket?.none)

                    ForEach(StatutTicket.allCases) { valeur in
                        Text(valeur.titre)
                            .tag(StatutTicket?.some(valeur))
                    }
                }

                Spacer()

                Image(systemName: "arrow.up.arrow.down")
                    .foregroundStyle(.secondary)

                Picker("filtre.tri", selection: $viewModel.tri) {
                    ForEach(OptionTri.allCases) { valeur in
                        Text(valeur.titre)
                            .tag(valeur)
                    }
                }
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 8)
    }

  

    @ViewBuilder
    private var liste: some View {
        if viewModel.tickets.isEmpty {
            ContentUnavailableView(
                "liste.vide.titre",
                systemImage: "tray",
                description: Text("liste.vide.message")
            )
        } else if viewModel.ticketsAffiches.isEmpty {
            ContentUnavailableView(
                "liste.aucunResultat.titre",
                systemImage: "magnifyingglass",
                description: Text("liste.aucunResultat.message")
            )
        } else {
            List {
                ForEach(viewModel.ticketsAffiches) { ticket in
                    NavigationLink(value: ticket.id) {
                        TicketRowView(ticket: ticket)
                    }
                }
                .onDelete { positions in
                    demanderSuppression(positions)
                }
            }
        }
    }

   

    // Le balayage ne supprime pas tout de suite : il demande d'abord une confirmation.
    private func demanderSuppression(_ positions: IndexSet) {
        guard let position = positions.first else {
            return
        }
        ticketASupprimer = viewModel.ticketsAffiches[position]
        afficherConfirmationSuppression = true
    }

    private func supprimerTicketChoisi() {
        if let ticket = ticketASupprimer {
            viewModel.supprimer(ticket)
        }
        ticketASupprimer = nil
    }
}

#Preview {
    ListeTicketsView(viewModel: TicketsViewModel(utilisateurId: UUID()))
}
                
