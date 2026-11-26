//
//  ParametresView.swift
//  
//
//  Created by Arielle Talabert on 19.10.2026.
//
import SwiftUI

struct ParametresView: View {

    // @Bindable : pour lier le Toggle à $preferences.modeNuit
    @Bindable var preferences: PreferencesViewModel
    let ticketsViewModel: TicketsViewModel

    @State private var afficherConfirmation = false

    var body: some View {

        NavigationStack {

            Form {
                Section{
                    Toggle("Mode nuit", isOn: $preferences.modeNuit)
                    
                }header:{
                    Text("Apparence")
                }

                Section{
                    Button("Réinitialiser les données", role: .destructive) {
                        afficherConfirmation = true
                    }
                }header:{
                    Text("Données")
                }
            }
            .navigationTitle("Paramètres")
            .confirmationDialog(
                "Réinitialiser les données ?",
                isPresented: $afficherConfirmation,
                titleVisibility: .visible
            ) {
                Button("Réinitialiser", role: .destructive) {
                    ticketsViewModel.reinitialiser()
                }

                Button("Annuler", role: .cancel) { }
            } message: {
                Text("Tous les tickets seront remplacés par les données de démonstration.")
            }
        }
    }
}

#Preview {
    ParametresView(
        preferences: PreferencesViewModel(),
        ticketsViewModel: TicketsViewModel()
    )
}
