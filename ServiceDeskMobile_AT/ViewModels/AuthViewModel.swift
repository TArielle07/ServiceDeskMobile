//
//  AuthViewModel.swift
//  ServiceDeskMobile_AT
//
//  Created by Arielle Talabert on 28.11.2026.
//

//  Les comptes : connexion, inscription, profil, mot de passe.
//  La session active (l'identifiant) est gardée avec @AppStorage dans les VUES,
//  comme dans les notes du prof : le ViewModel ne fait que chercher le compte.
//

import Foundation
import Observation

@Observable
final class AuthViewModel {
    
    private(set) var utilisateurs: [Utilisateur] = []
    
    private let service = UtilisateurService()
    
    // Chargement des comptes au démarrage
    init() {
        utilisateurs = service.charger()
    }
    
    
    
    /// L'utilisateur de la session, ou nil si l'identifiant est vide, mal formé ou inconnu.
    func utilisateur(avecId idTexte: String) -> Utilisateur? {
        guard let id = UUID(uuidString: idTexte) else {
            return nil
        }
        return utilisateurs.first { $0.id == id }
    }
    
    
    
    /// Retourne l'utilisateur si le courriel et le mot de passe sont bons, sinon nil.
    func connecter(courriel: String, motDePasse: String) -> Utilisateur? {
        utilisateurs.first {
            memeCourriel($0.courriel, courriel) && $0.motDePasse == motDePasse
        }
    }
    
    
    
    /// Retourne la clé du message d'erreur, ou nil si tout est valide.
    func erreurInscription(
        prenom: String,
        nom: String,
        courriel: String,
        motDePasse: String,
        confirmation: String
    ) -> String? {
        let champs = [prenom, nom, courriel, motDePasse, confirmation]
        
        if champs.contains(where: { nettoyer($0).isEmpty }) {
            return "erreur.champsVides"
        }
        if !estCourrielValide(courriel) {
            return "erreur.courrielInvalide"
        }
        if motDePasse != confirmation {
            return "erreur.motsDePasseDifferents"
        }
        if utilisateurs.contains(where: { memeCourriel($0.courriel, courriel) }) {
            return "erreur.courrielExistant"
        }
        return nil
    }
    
    /// Crée le compte, le sauvegarde et le retourne. (Appeler erreurInscription avant.)
    func inscrire(
        prenom: String,
        nom: String,
        courriel: String,
        motDePasse: String
    ) -> Utilisateur {
        let nouvelUtilisateur = Utilisateur(
            prenom: nettoyer(prenom),
            nom: nettoyer(nom),
            courriel: nettoyer(courriel).lowercased(),
            motDePasse: motDePasse
        )
        utilisateurs.append(nouvelUtilisateur)
        sauvegarder()
        return nouvelUtilisateur
    }
    
    
    
    /// Le prénom et le nom ne doivent pas être vides.
    func erreurProfil(prenom: String, nom: String) -> String? {
        if nettoyer(prenom).isEmpty || nettoyer(nom).isEmpty {
            return "erreur.champsVides"
        }
        return nil
    }
    
    func modifierProfil(id: UUID, prenom: String, nom: String) {
        guard let index = utilisateurs.firstIndex(where: { $0.id == id }) else {
            return
        }
        utilisateurs[index].prenom = nettoyer(prenom)
        utilisateurs[index].nom = nettoyer(nom)
        sauvegarder()
    }
    
    /// Retourne la clé du message d'erreur, ou nil si le mot de passe a été changé.
    func changerMotDePasse(
        id: UUID,
        actuel: String,
        nouveau: String,
        confirmation: String
    ) -> String? {
        guard let index = utilisateurs.firstIndex(where: { $0.id == id }) else {
            return "erreur.utilisateurIntrouvable"
        }
        if utilisateurs[index].motDePasse != actuel {
            return "erreur.motDePasseActuel"
        }
        if nouveau.isEmpty {
            return "erreur.champsVides"
        }
        if nouveau != confirmation {
            return "erreur.motsDePasseDifferents"
        }
        
        utilisateurs[index].motDePasse = nouveau
        sauvegarder()
        return nil
    }
    
    
    
    private func nettoyer(_ texte: String) -> String {
        texte.trimmingCharacters(in: .whitespacesAndNewlines)
    }
    
    /// Compare deux courriels sans tenir compte des majuscules et minuscules.
    private func memeCourriel(_ premier: String, _ second: String) -> Bool {
        nettoyer(premier).lowercased() == nettoyer(second).lowercased()
    }
    
    /// Format simple : texte@domaine.ext, sans espace.
    private func estCourrielValide(_ courriel: String) -> Bool {
        let texte = nettoyer(courriel)
        let parties = texte.split(separator: "@")
        
        guard parties.count == 2,
              let avant = parties.first,
              let domaine = parties.last else {
            return false
        }
        
        return !avant.isEmpty
        && domaine.contains(".")
        && !domaine.hasPrefix(".")
        && !domaine.hasSuffix(".")
        && !texte.contains(" ")
    }
    
    private func sauvegarder(){
        service.sauvegarder(utilisateurs)
    }
    
}
