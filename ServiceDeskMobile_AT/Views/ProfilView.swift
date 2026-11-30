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
    
    @State private var afficherModification = false
    @State private var afficherMotDepasse = false
    
    // Copies modifiables, comme ModifierContactView du prof
    @State private var prenom: String
    @State private var nom: String
    
    //@State private var messageErreur: String?
    private var compte: Utilisateur {
        authViewModel.utilisateur(avecId: utilisateur.id.uuidString) ?? utilisateur
    }
    
    init(utilisateur: Utilisateur, authViewModel: AuthViewModel) {
        self.utilisateur = utilisateur
        self.authViewModel = authViewModel
        _prenom = State(initialValue: utilisateur.prenom)
        _nom = State(initialValue: utilisateur.nom)
    }
    
    var body: some View {
        Form {
            Section {
                LabeledContent("champ.prenom", value: compte.prenom)
                LabeledContent("champ.nom", value: compte.nom)
                LabeledContent("champ.courriel", value: compte.courriel)
            }
            header: {
                Text("profil.section.informations")
            }
            
            Section{
                Button{
                    afficherModification = true
                } label: {
                    Label("Modifier le profil", systemImage: "pencil")
                }
                
                Button{
                    afficherMotDepasse = true
                } label: {
                    Label("Changer le mot de passe", systemImage: "key")
                }
            }
            header: {
                Text("detail.section.actions")
            }
            
            
        }
        .navigationTitle("profil.titre")
        .sheet(isPresented: $afficherModification) {
            ModifierProfilView(utilisateur: utilisateur, authViewModel: authViewModel)
        }
        .sheet(isPresented: $afficherMotDepasse) {
            ChangerMotDePasseView(utilisateurId: compte.id, authViewModel: authViewModel)
        }
        
    }
    
    
}

#Preview{
    NavigationStack{
        ProfilView(utilisateur: Utilisateur.exemple, authViewModel: AuthViewModel() )
    }
}
