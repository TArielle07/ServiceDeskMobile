//
//  AccueilView.swift
//  
//
//  Created by Arielle Talabert on 19.10.2026.
//

import SwiftUI

struct AccueilView: View {

    let viewModel: TicketsViewModel

    // L'onglet appartient à RacineView : l'accueil peut le changer → @Binding
    @Binding var ongletSelectionne: Int

    @State private var afficherAjout = false

    private let colonnes = [
        GridItem(.adaptive(minimum: 140), spacing: 16)
    ]

    var body: some View {

        NavigationStack {

            ScrollView {
                VStack(alignment: .leading, spacing: 24) {

                    // Total
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Total des tickets")
                            .font(.headline)
                            .foregroundStyle(.secondary)

                        Text("\(viewModel.nombreTotal)")
                            .font(.largeTitle)
                            .bold()
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(.gray.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: 16))

                    // Par statut
                    Text("Par statut")
                        .font(.title2)
                        .bold()

                    LazyVGrid(columns: colonnes, spacing: 16) {
                        ForEach(StatutTicket.allCases) { statut in
                            carteStatut(statut)
                        }
                    }

                    // Accès rapide
                    Text("Accès rapide")
                        .font(.title2)
                        .bold()

                    ViewThatFits(in: .horizontal) {
                        HStack(spacing: 12) {
                            boutonNouvelleDemande
                            boutonVoirTickets
                        }
                        VStack(spacing: 12) {
                            boutonNouvelleDemande
                            boutonVoirTickets
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Tableau de bord")
            .sheet(isPresented: $afficherAjout) {
                FormulaireTicketView { ticket in
                    viewModel.ajouter(ticket)
                }
            }
        }
    }

    private func carteStatut(_ statut: StatutTicket) -> some View {
        VStack(spacing: 8) {
            Text("\(viewModel.nombre(pour: statut))")
                .font(.largeTitle)
                .bold()

            Text(statut.libellePluriel)
                .foregroundStyle(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(statut.couleur.opacity(0.20))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        
    }

    private var boutonNouvelleDemande: some View {
        Button {
            afficherAjout = true
        } label: {
            Label("Nouvelle demande", systemImage: "plus.circle.fill")
                .frame(maxWidth: .infinity)
                
        }
        .buttonStyle(.borderedProminent)
        .tint(.teal)
        
    }

    private var boutonVoirTickets: some View {
        Button {
            ongletSelectionne = 1   // 1 = onglet Tickets
        } label: {
            Label("Voir les tickets", systemImage: "list.bullet")
                .frame(maxWidth: .infinity)
        }
        .buttonStyle(.bordered)
        .tint(.blue)
    }
}

#Preview {
    AccueilView(viewModel: TicketsViewModel(), ongletSelectionne: .constant(0))
}
