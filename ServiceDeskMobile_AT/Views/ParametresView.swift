//
//  ParametresView.swift
//  
//
//  Created by Arielle Talabert on 19.10.2026.

//  Profil, mode sombre, langue, réinitialisation, déconnexion.


import SwiftUI

struct ParametresView: View {

    let utilisateur: Utilisateur
    let authViewModel: AuthViewModel
    let ticketsViewModel: TicketsViewModel

    // Préférences globales : même clé que dans MyApp → même valeur
    @AppStorage(Cle.modeSombre) private var modeSombre = false
    @AppStorage(Cle.langue) private var langue = "fr"

    // Session active : la vider = se déconnecter
    @AppStorage(Cle.utilisateurConnecteID) private var utilisateurConnecteID = ""

    @State private var afficherReinitialisation = false
    @State private var afficherDeconnexion = false

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    NavigationLink {
                        ProfilView(utilisateur: utilisateur, authViewModel: authViewModel)
                    } label: {
                        VStack(alignment: .leading, spacing: 2) {
                            Text(utilisateur.nomComplet)
                                .font(.headline)
                            Text(utilisateur.courriel)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    }
                } header: {
                    Text("parametres.section.profil")
                }

                Section {
                    Toggle(isOn: $modeSombre) {
                        Label("parametres.modeSombre", systemImage: "moon.fill")
                    }
                } header: {
                    Text("parametres.section.apparence")
                }

                Section {
                    Picker(selection: $langue) {
                        Text("langue.francais").tag("fr")
                        Text("langue.anglais").tag("en")
                    } label: {
                        Label("parametres.langue", systemImage: "globe")
                    }
                } header: {
                    Text("parametres.section.langue")
                }

                Section {
                    Button(role: .destructive) {
                        afficherReinitialisation = true
                    } label: {
                        Label("parametres.reinitialiser", systemImage: "arrow.counterclockwise")
                    }
                } header: {
                    Text("parametres.section.donnees")
                }

                Section {
                    Button(role: .destructive) {
                        afficherDeconnexion = true
                    } label: {
                        Label(
                            "parametres.deconnexion",
                            systemImage: "rectangle.portrait.and.arrow.right"
                        )
                    }
                } header: {
                    Text("parametres.section.compte")
                }
            }
            .navigationTitle("onglet.parametres")
            .confirmationDialog(
                "parametres.reinitialiser.titre",
                isPresented: $afficherReinitialisation,
                titleVisibility: .visible
            ) {
                Button("parametres.reinitialiser.confirmer", role: .destructive) {
                    ticketsViewModel.reinitialiser()
                }
                Button("bouton.annuler", role: .cancel) { }.tint(.red)
            } message: {
                Text("parametres.reinitialiser.message")
            }
            .alert("parametres.deconnexion.titre", isPresented: $afficherDeconnexion) {
                Button("bouton.annuler", role: .cancel) { }.tint(.red)
                Button("parametres.deconnexion", role: .destructive) {
                    utilisateurConnecteID = ""   // session supprimée, données conservées
                }
            } message: {
                Text("parametres.deconnexion.message")
            }
        }
    }
}

#Preview {
    let utilisateur = Utilisateur.exemple

    ParametresView(
        utilisateur: utilisateur,
        authViewModel: AuthViewModel(),
        ticketsViewModel: TicketsViewModel(utilisateurId: utilisateur.id)
    )
}
