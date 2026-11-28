//
//  Inscription.swift
//  ServiceDeskMobile_AT
//
//  Created by Arielle Talabert on 28.11.2026.
//  Création d'un compte. Les règles de validation sont dans AuthViewModel.


import SwiftUI


struct InscriptionView: View {


    let authViewModel: AuthViewModel


    @AppStorage(Cle.utilisateurConnecteID) private var utilisateurConnecteID = ""


    @State private var prenom = ""
    @State private var nom = ""
    @State private var courriel = ""
    @State private var motDePasse = ""
    @State private var confirmation = ""
    @State private var messageErreur: String?


    var body: some View {
        Form {
            Section {
                TextField("champ.prenom", text: $prenom)
                TextField("champ.nom", text: $nom)
            } header: {
                Text("inscription.section.identite")
            }


            Section {
                TextField("champ.courriel", text: $courriel)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()


                SecureField("champ.motDePasse", text: $motDePasse)
                SecureField("champ.confirmation", text: $confirmation)
            } header: {
                Text("inscription.section.compte")
            } footer: {
                if let messageErreur {
                    Text(LocalizedStringKey(messageErreur))
                        .foregroundStyle(.red)
                }
            }


            Section {
                Button {
                    creerCompte()
                } label: {
                    Text("inscription.bouton")
                        .bold()
                        .frame(maxWidth: .infinity)
                }
            }
        }
        .navigationTitle("inscription.titre")
    }


    private func creerCompte() {
        // 1. Le ViewModel valide (règles métier)
        if let erreur = authViewModel.erreurInscription(
            prenom: prenom,
            nom: nom,
            courriel: courriel,
            motDePasse: motDePasse,
            confirmation: confirmation
        ) {
            messageErreur = erreur
            return
        }


        // 2. Le ViewModel crée et sauvegarde le compte
        let utilisateur = authViewModel.inscrire(
            prenom: prenom,
            nom: nom,
            courriel: courriel,
            motDePasse: motDePasse
        )


        // 3. La session devient active → RacineView affiche l'application
        utilisateurConnecteID = utilisateur.id.uuidString
    }
}


#Preview {
    NavigationStack {
        InscriptionView(authViewModel: AuthViewModel())
    }
}
