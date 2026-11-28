//
//  DonneesDemo.swift
//  ServiceDeskMobile
//
//  Créé par Khalil Loghlam.
//  420-249-AH — Projet 1

//  Fichier fourni au Projet 1, modifié pour la V2 :
//  chaque demande a un propriétaire et une localisation
//  (coordonnées OU emplacement descriptif).
//

import Foundation

enum DonneesDemo {

  /// 12 demandes de démonstration pour un utilisateur.
  /// 8 avec coordonnées (visibles sur la carte), 4 avec emplacement seulement.
  static func tickets(pour proprietaireId: UUID) -> [Ticket] {
      [
          ticket(proprietaireId, "Problème Wi-Fi au 3e étage",
                 "Le réseau sans fil se déconnecte toutes les 10 minutes.",
                 .reseau, .haute, .enCours, joursPasses: 2,
                 latitude: 45.5536, longitude: -73.6458,
                 batiment: "Pavillon A", local: "A-312"),
          ticket(proprietaireId, "Installation de Microsoft Teams",
                 "Besoin de Teams sur le portable pour les rencontres à distance.",
                 .logiciel, .basse, .resolu, joursPasses: 9,
                 batiment: "Pavillon B", local: "B-214"),
          ticket(proprietaireId, "Impossible d'imprimer en couleur",
                 "L'imprimante du 2e étage n'imprime qu'en noir et blanc.",
                 .imprimante, .moyenne, .ferme, joursPasses: 15,
                 latitude: 45.5019, longitude: -73.5674, local: "C-205"),
          ticket(proprietaireId, "Mot de passe expiré",
                 "Le mot de passe a expiré et la session ne peut plus être ouverte.",
                 .compteUtilisateur, .haute, .resolu, joursPasses: 6,
                 latitude: 45.5088, longitude: -73.5540),
          ticket(proprietaireId, "Serveur de fichiers inaccessible",
                 "Le dossier partagé de la comptabilité ne répond plus.",
                 .reseau, .critique, .nouveau, joursPasses: 0.2,
                 batiment: "Salle des serveurs", local: "S-001"),
          ticket(proprietaireId, "Demande de formation sur Excel",
                 "L'équipe souhaite une formation sur les tableaux croisés dynamiques.",
                 .autre, .basse, .enCours, joursPasses: 4,
                 latitude: 45.5231, longitude: -73.5817),
          ticket(proprietaireId, "VPN qui se déconnecte",
                 "Le VPN se coupe après quelques minutes en télétravail.",
                 .reseau, .haute, .nouveau, joursPasses: 1,
                 latitude: 45.4972, longitude: -73.5791),
          ticket(proprietaireId, "Licence Adobe expirée",
                 "Acrobat indique que la licence est expirée.",
                 .logiciel, .moyenne, .enCours, joursPasses: 5,
                 batiment: "Bibliothèque", local: "Poste 12"),
          ticket(proprietaireId, "Clavier défectueux",
                 "Plusieurs touches du clavier ne répondent plus.",
                 .materiel, .basse, .resolu, joursPasses: 12,
                 latitude: 45.5600, longitude: -73.6000),
          ticket(proprietaireId, "Accès refusé au dossier partagé",
                 "Message « accès refusé » sur le dossier des ressources humaines.",
                 .compteUtilisateur, .haute, .enCours, joursPasses: 3,
                 batiment: "Pavillon D", local: "D-118"),
          ticket(proprietaireId, "Bourrage papier récurrent",
                 "L'imprimante du rez-de-chaussée se bloque à chaque impression.",
                 .imprimante, .basse, .ferme, joursPasses: 20,
                 latitude: 45.5450, longitude: -73.6380, local: "Hall"),
          ticket(proprietaireId, "Application de paie qui plante",
                 "L'application se ferme au moment de générer les talons de paie.",
                 .logiciel, .critique, .nouveau, joursPasses: 0.5,
                 latitude: 45.5150, longitude: -73.5600)
      ]
  }

  // Fonction d'aide : évite de répéter Ticket(...) 12 fois.
  private static func ticket(
      _ proprietaireId: UUID,
      _ titre: String,
      _ description: String,
      _ categorie: CategorieTicket,
      _ priorite: PrioriteTicket,
      _ statut: StatutTicket,
      joursPasses: Double,
      latitude: Double? = nil,
      longitude: Double? = nil,
      batiment: String = "",
      local: String = ""
  ) -> Ticket {
      Ticket(
          proprietaireId: proprietaireId,
          titre: titre,
          description: description,
          categorie: categorie,
          priorite: priorite,
          statut: statut,
          dateCreation: Date(timeIntervalSinceNow: -joursPasses * 86_400),
          latitude: latitude,
          longitude: longitude,
          batiment: batiment,
          local: local
      )
  }
}
