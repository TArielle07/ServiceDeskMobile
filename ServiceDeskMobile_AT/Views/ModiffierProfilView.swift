//
//  ModiffierProfilView.swift
//  ServiceDeskMobile_AT
//
//  Created by Arielle Talabert (Étudiant) on 2026-11-30.
//

//  Feuille (.sheet) pour modifier le prénom et le nom.
//  Rien n'est enregistré tant qu'on n'appuie pas sur Enregistrer.
//


import SwiftUI


struct ModifierProfilView: View {


    let utilisateur: Utilisateur
    let authViewModel: AuthViewModel


    @Environment(\.dismiss) private var dismiss



    @State private var prenom: String
    @State private var nom: String
    @State private var messageErreur: String?


    init(utilisateur: Utilisateur, authViewModel: AuthViewModel) {
        self.utilisateur = utilisateur
        self.authViewModel = authViewModel
        _prenom = State(initialValue: utilisateur.prenom)
        _nom = State(initialValue: utilisateur.nom)
    }


    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("champ.prenom", text: $prenom)
                    TextField("champ.nom", text: $nom)
                } header: {
                    Text("profil.section.informations")
                } footer: {
                    if let messageErreur {
                        Text(LocalizedStringKey(messageErreur))
                            .foregroundStyle(.red)
                    }
                }


                Section {
                    LabeledContent("champ.courriel", value: utilisateur.courriel)
                } footer: {
                    Text("profil.aideCourriel")
                }
            }
            .navigationTitle("profil.modifier")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("bouton.annuler") {
                        dismiss()
                    }.tint(.red)
                }


                ToolbarItem(placement: .confirmationAction) {
                    Button("bouton.enregistrer") {
                        enregistrer()
                    }
                }
            }
        }
    }


    private func enregistrer() {
        if let erreur = authViewModel.erreurProfil(prenom: prenom, nom: nom) {
            messageErreur = erreur
            return
        }
        authViewModel.modifierProfil(id: utilisateur.id, prenom: prenom, nom: nom)
        dismiss()
    }
}


#Preview {
    ModifierProfilView(utilisateur: Utilisateur.exemple, authViewModel: AuthViewModel())
}
