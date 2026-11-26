//
//  ListeTicketsView.swift
//  
//
//  Created by Arielle Talabert on 19.10.2026.
//
import SwiftUI

struct ListeTicketsView: View {

    // @Bindable : pour lier $viewModel.recherche, $viewModel.filtreStatut, $viewModel.tri
    @Bindable var viewModel: TicketsViewModel

    @State private var afficherAjout = false

    var body: some View {

        NavigationStack {

            List {
                Section {
                    Picker("Statut", selection: $viewModel.filtreStatut) {
                        Text("Tous")
                            .tag(StatutTicket?.none)

                        ForEach(StatutTicket.allCases) { valeur in
                            Text(valeur.libelle)
                                .tag(StatutTicket?.some(valeur))
                        }
                    }

                    Picker("Trier par", selection: $viewModel.tri) {
                        ForEach(OptionTri.allCases) { valeur in
                            Text(valeur.titre)
                                .tag(valeur)
                        }
                    }
                }header: {
                    Text("Filtrer et trier")
                }
                

                Section{
                    if viewModel.tickets.isEmpty {
                        ContentUnavailableView(
                            "Aucun ticket",
                            systemImage: "tray",
                            description: Text("Créez une demande avec le bouton +.")
                        )
                    } else if viewModel.ticketsAffiches.isEmpty {
                        ContentUnavailableView(
                            "Aucun résultat",
                            systemImage: "magnifyingglass",
                            description: Text("Aucun ticket ne correspond à la recherche ou au filtre.")
                        )
                    } else {
                        ForEach(viewModel.ticketsAffiches) { ticket in
                            NavigationLink(value: ticket.id) {
                                TicketRowView(ticket: ticket)
                            }
                        }
                    }
                }header: {
                    Text("Tickets")
                }
                
            }
            .navigationTitle("Tickets")
            .searchable(text: $viewModel.recherche, prompt: "Rechercher un ticket")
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
                FormulaireTicketView { ticket in
                    viewModel.ajouter(ticket)
                }
            }
        }
    }
}

#Preview {
    ListeTicketsView(viewModel: TicketsViewModel())
}
