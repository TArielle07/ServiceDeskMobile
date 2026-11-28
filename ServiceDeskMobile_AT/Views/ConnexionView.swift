//
//  ConnexionView.swift
//  ServiceDeskMobile_AT
//
//  Created by Arielle Talabert on 28.11.2026.
//  Écran affiché quand aucune session n'est active.


import SwiftUI

struct ConnexionView: View {

    let authViewModel: AuthViewModel

    // Même clé que RacineView : la modifier ici fait changer l'écran là-bas
    @AppStorage(Cle.utilisateurConnecteID) private var utilisateurConnecteID = ""

    @State private var courriel = ""
    @State private var motDePasse = ""
    @State private var messageErreur: String?

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    VStack(spacing: 8) {
                        Image(systemName: "wrench.and.screwdriver.fill")
                            .font(.largeTitle)
                            .foregroundStyle(.teal)

                        Text("connexion.bienvenue")
                            .font(.title2)
                            .bold()

                        Text("connexion.sousTitre")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
                }

                Section {
                    TextField("champ.courriel", text: $courriel)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()

                    SecureField("champ.motDePasse", text: $motDePasse)
                } footer: {
                    if let messageErreur {
                        Text(LocalizedStringKey(messageErreur))
                            .foregroundStyle(.red)
                    }
                }

                Section {
                    Button {
                        seConnecter()
                    } label: {
                        Text("connexion.bouton")
                            .bold()
                            .frame(maxWidth: .infinity)
                    }

                    NavigationLink("connexion.creerCompte") {
                        InscriptionView(authViewModel: authViewModel)
                    }
                }
            }
            .navigationTitle("connexion.titre")
        }
    }

    private func seConnecter() {
        if let utilisateur = authViewModel.connecter(courriel: courriel, motDePasse: motDePasse) {
            messageErreur = nil
            utilisateurConnecteID = utilisateur.id.uuidString   // la session devient active
        } else {
            messageErreur = "erreur.connexion"
        }
    }
}

#Preview {
    ConnexionView(authViewModel: AuthViewModel())
}
