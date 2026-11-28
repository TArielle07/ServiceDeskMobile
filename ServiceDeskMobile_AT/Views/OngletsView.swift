//
//  OngletsView.swift
//  ServiceDeskMobile_AT
//
//  Created by Arielle Talabert on 28.11.2026.
//  Le TabView (Accueil, Demandes, Paramètres) de l'utilisateur connecté.
//  C'était RacineView au Projet 1.
//

import SwiftUI

struct OngletsView: View {

    let utilisateur: Utilisateur
    let authViewModel: AuthViewModel

    // Un TicketsViewModel par connexion : il ne contient que les demandes de CET utilisateur
    @State private var ticketsViewModel: TicketsViewModel

    // 0 = Accueil, 1 = Demandes, 2 = Paramètres
    @State private var ongletSelectionne = 0

    init(utilisateur: Utilisateur, authViewModel: AuthViewModel) {
        self.utilisateur = utilisateur
        self.authViewModel = authViewModel
        _ticketsViewModel = State(initialValue: TicketsViewModel(utilisateurId: utilisateur.id))
    }

    var body: some View {
        TabView(selection: $ongletSelectionne) {

            AccueilView(
                viewModel: ticketsViewModel,
                utilisateur: utilisateur,
                ongletSelectionne: $ongletSelectionne
            )
            .tabItem {
                Label("onglet.accueil", systemImage: "house")
            }
            .tag(0)

            ListeTicketsView(viewModel: ticketsViewModel)
                .tabItem {
                    Label("onglet.demandes", systemImage: "list.bullet")
                }
                .tag(1)

            ParametresView(
                utilisateur: utilisateur,
                authViewModel: authViewModel,
                ticketsViewModel: ticketsViewModel
            )
            .tabItem {
                Label("onglet.parametres", systemImage: "gearshape")
            }
            .tag(2)
        }
    }
}

#Preview {
    OngletsView(
        utilisateur: Utilisateur.exemple,
        authViewModel: AuthViewModel()
    )
}
