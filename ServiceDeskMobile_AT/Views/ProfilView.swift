//
//  ProfilView.swift
//  ServiceDeskMobile_AT
//
//  Created by Arielle Talabert on 28.11.2026.

//  Prénom et nom modifiables, courriel en lecture seule,
//  accès à « Changer le mot de passe » (.sheet).
//

import SwiftUI

struct ProfilView: View {

    let utilisateur: Utilisateur
    let authViewModel: AuthViewModel

    // Copies modifiables, comme ModifierContactView du prof
    @State private var prenom: String
    @State private var nom: String

    @State private var messageErreur: String?
    @State private var afficherEnregistre = false
    @State private var afficherMotDePasse = false

    init(utilisateur: Utilisateur, authViewModel: AuthViewModel) {
        self.utilisateur = utilisateur
        self.authViewModel = authViewModel
        _prenom = State(initialValue: utilisateur.prenom)
        _nom = State(initialValue: utilisateur.nom)
    }

    var body: some View {
        Form {
            Section {
                TextField("champ.prenom", text: $prenom)
                TextField("champ.nom", text: $nom)
                LabeledContent("champ.courriel", value: utilisateur.courriel)
            } header: {
                Text("profil.section.informations")
            } footer: {
                if let messageErreur {
                    Text(LocalizedStringKey(messageErreur))
                        .foregroundStyle(.red)
                } else {
                    Text("profil.aideCourriel")
                }
            }

            Section {
                Button("bouton.enregistrer") {
                    enregistrer()
                }
            }

            Section {
                Button {
                    afficherMotDePasse = true
                } label: {
                    Label("profil.changerMotDePasse", systemImage: "key")
                }
            }
        }
        .navigationTitle("profil.titre")
        .sheet(isPresented: $afficherMotDePasse) {
            ChangerMotDePasseView(utilisateurId: utilisateur.id, authViewModel: authViewModel)
        }
        .alert("profil.enregistre", isPresented: $afficherEnregistre) {
            Button("bouton.ok") { }
        }
    }

    private func enregistrer() {
        if let erreur = authViewModel.erreurProfil(prenom: prenom, nom: nom) {
            messageErreur = erreur
            return
        }
        authViewModel.modifierProfil(id: utilisateur.id, prenom: prenom, nom: nom)
        messageErreur = nil
        afficherEnregistre = true
    }
}

#Preview {
    NavigationStack {
        ProfilView(
            utilisateur: Utilisateur.exemple,
            authViewModel: AuthViewModel()
        )
    }
}
