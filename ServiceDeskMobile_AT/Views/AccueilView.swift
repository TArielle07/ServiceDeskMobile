//
//  AccueilView.swift
//  
//
//  Created by Arielle Talabert on 19.10.2026.
//
//  Tableau de bord de l'utilisateur connecté.

import SwiftUI

struct AccueilView: View {

    let viewModel: TicketsViewModel
    let utilisateur: Utilisateur

    // L'onglet appartient à OngletsView : l'accueil peut le changer → @Binding
    @Binding var ongletSelectionne: Int

    @State private var afficherAjout = false
    @AppStorage(Cle.modeSombre) private var modeSombre = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {

                    // Bonjour + total
                    VStack(alignment: .leading, spacing: 4) {
                        Text("accueil.bonjour \(utilisateur.prenom)")
                            .font(.title2)
                            .bold()

                        Text("accueil.mesDemandes \(viewModel.nombreTotal)")
                            .font(.headline)
                            .foregroundStyle(.secondary)
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(.background)
                    .clipShape(RoundedRectangle(cornerRadius: 16))

                    // Par statut
                    Text("accueil.parStatut")
                        .font(.title2)
                        .bold()

                    VStack(spacing: 12) {
                        ForEach(StatutTicket.allCases) { statut in
                            bandeStatut(statut)
                        }
                    }

                    // Accès rapide
                    Text("accueil.accesRapide")
                        .font(.title2)
                        .bold()

                    ViewThatFits(in: .horizontal) {
                        HStack(spacing: 12) {
                            boutonNouvelleDemande
                            boutonVoirDemandes
                        }
                        VStack(spacing: 12) {
                            boutonNouvelleDemande
                            boutonVoirDemandes
                        }
                    }
                }
                .padding()
            }
            .background(modeSombre ? Color.clear : Color.fondRose)
            .navigationTitle("accueil.titre")
            .sheet(isPresented: $afficherAjout) {
                FormulaireTicketView(proprietaireId: viewModel.utilisateurId) { ticket in
                    viewModel.ajouter(ticket)
                }
            }
        }
    }

    /// Une bande pleine largeur : icône + nom à gauche, nombre à droite
    private func bandeStatut(_ statut: StatutTicket) -> some View {
        HStack(spacing: 12) {
            Image(systemName: statut.icone)
                .font(.title2)
                .foregroundStyle(statut.couleur)
                .frame(width: 32)

            Text(statut.titrePluriel)
                .font(.headline)

            Spacer()

            Text(viewModel.nombre(pour: statut), format: .number)
                .font(.title)
                .bold()
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(statut.couleur.opacity(0.15))
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }

    private var boutonNouvelleDemande: some View {
        Button {
            afficherAjout = true
        } label: {
            Label("accueil.nouvelleDemande", systemImage: "plus.circle.fill")
                .frame(maxWidth: .infinity)
        }
        .buttonStyle(.borderedProminent)
        .tint(.pivoine)
    }

    private var boutonVoirDemandes: some View {
        Button {
            ongletSelectionne = 1   // 1 = onglet Demandes
        } label: {
            Label("accueil.voirDemandes", systemImage: "list.bullet")
                .frame(maxWidth: .infinity)
        }
        .buttonStyle(.borderedProminent)
        .tint(.grenat)
    }
}

#Preview("Français") {
    AccueilView(
        viewModel: TicketsViewModel(utilisateurId: UUID()),
        utilisateur: Utilisateur.exemple,
        ongletSelectionne: .constant(0)
    )
    .environment(\.locale, Locale(identifier: "fr"))
}

#Preview("English") {
    AccueilView(
        viewModel: TicketsViewModel(utilisateurId: UUID()),
        utilisateur: Utilisateur.exemple,
        ongletSelectionne: .constant(0)
    )
    .environment(\.locale, Locale(identifier: "en"))
}

       
