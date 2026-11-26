
//
//  RacineView.swift
//  
//
//  Created by Arielle Talabert on 19.10.2026.
//
import SwiftUI

struct RacineView: View {

    let ticketsViewModel: TicketsViewModel
    let preferencesViewModel: PreferencesViewModel

    // 0 = Accueil, 1 = Tickets, 2 = Paramètres
    @State private var ongletSelectionne = 0

    var body: some View {

        TabView(selection: $ongletSelectionne) {

            AccueilView(viewModel: ticketsViewModel, ongletSelectionne: $ongletSelectionne)
                .tabItem {
                    Label("Accueil", systemImage: "house")
                }
                .tag(0)

            ListeTicketsView(viewModel: ticketsViewModel)
                .tabItem {
                    Label("Tickets", systemImage: "list.bullet")
                }
                .tag(1)

            ParametresView(preferences: preferencesViewModel, ticketsViewModel: ticketsViewModel)
                .tabItem {
                    Label("Paramètres", systemImage: "gearshape")
                }
                .tag(2)
        }
    }
}

#Preview {
    RacineView(
        ticketsViewModel: TicketsViewModel(),
        preferencesViewModel: PreferencesViewModel()
    )
}
