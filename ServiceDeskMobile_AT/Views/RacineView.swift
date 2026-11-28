
//
//  RacineView.swift
//  
//
//  Created by Arielle Talabert on 19.10.2026.
//
import SwiftUI

struct RacineView: View {

    let authViewModel: AuthViewModel

    // Session active : seulement l'IDENTIFIANT de l'utilisateur (jamais le mot de passe)
    @AppStorage(Cle.utilisateurConnecteID) private var utilisateurConnecteID = ""

    var body: some View {
        // Il ne suffit pas que l'identifiant soit non vide : le compte doit exister
        if let utilisateur = authViewModel.utilisateur(avecId: utilisateurConnecteID) {
            OngletsView(utilisateur: utilisateur, authViewModel: authViewModel)
        } else {
            ConnexionView(authViewModel: authViewModel)
        }
    }
}

#Preview {
    RacineView(authViewModel: AuthViewModel())
}
                   
