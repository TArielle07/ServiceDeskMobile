//
//  ChangerMotDePasseView.swift
//  ServiceDeskMobile_AT
//
//  Created by Arielle Talabert on 28.11.2026.
// Feuille (.sheet) : mot de passe actuel, nouveau, confirmation.
//

import SwiftUI

struct ChangerMotDePasseView: View {

    let utilisateurId: UUID
    let authViewModel: AuthViewModel

    @Environment(\.dismiss) private var dismiss

    @State private var actuel = ""
    @State private var nouveau = ""
    @State private var confirmation = ""
    @State private var messageErreur: String?

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    SecureField("motDePasse.actuel", text: $actuel)
                }

                Section {
                    SecureField("motDePasse.nouveau", text: $nouveau)
                    SecureField("motDePasse.confirmation", text: $confirmation)
                } footer: {
                    if let messageErreur {
                        Text(LocalizedStringKey(messageErreur))
                            .foregroundStyle(.red)
                    }
                }
            }
            .navigationTitle("profil.changerMotDePasse")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("bouton.annuler") {
                        dismiss()
                    }
                    .tint(.red)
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
        let erreur = authViewModel.changerMotDePasse(
            id: utilisateurId,
            actuel: actuel,
            nouveau: nouveau,
            confirmation: confirmation
        )

        if let erreur {
            messageErreur = erreur
        } else {
            dismiss()
        }
    }
}

#Preview {
    ChangerMotDePasseView(utilisateurId: UUID(), authViewModel: AuthViewModel())
}
