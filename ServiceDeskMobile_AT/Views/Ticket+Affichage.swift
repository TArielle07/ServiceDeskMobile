//
//  Ticket+Affichage.swift
//  ServiceDeskMobile_AT
//
//  Created by Arielle Talabert on 28.11.2026.
//

//  Extensions des modèles pour l'AFFICHAGE : textes traduits (clés du
//  String Catalog), couleurs, icônes et coordonnée pour la carte.
//  Remplace StatutTicketCouleur.swift du Projet 1.
//

import SwiftUI
import MapKit

// LocalizedStringKey : SwiftUI cherche la traduction dans Localizable.xcstrings.

// Palette « Pivoine » : couleurs de l'app définies une seule fois
extension Color {
    static let fondRose  = Color(red: 0.99, green: 0.94, blue: 0.96)  // #FCEFF4
    static let pivoine   = Color(red: 0.76, green: 0.09, blue: 0.36)  // #C2185B
    static let grenat    = Color(red: 0.37, green: 0.07, blue: 0.14)  // #5E1224
    static let corail    = Color(red: 1.00, green: 0.54, blue: 0.50)  // #FF8A80
    static let or        = Color(red: 0.95, green: 0.76, blue: 0.31)  // #F2C14E
    static let turquoise = Color(red: 0.30, green: 0.71, blue: 0.67)  // #4DB6AC
    static let lavande   = Color(red: 0.69, green: 0.64, blue: 0.77)  // #B0A3C4
}

extension StatutTicket {
    var titre: LocalizedStringKey {
        switch self {
        case .nouveau: return "statut.nouveau"
        case .enCours: return "statut.enCours"
        case .resolu: return "statut.resolu"
        case .ferme: return "statut.ferme"
        }
    }

    var titrePluriel: LocalizedStringKey {
        switch self {
        case .nouveau: return "statut.nouveau.pluriel"
        case .enCours: return "statut.enCours.pluriel"
        case .resolu: return "statut.resolu.pluriel"
        case .ferme: return "statut.ferme.pluriel"
        }
    }

    var couleur: Color {
        switch self {
        case .nouveau: return .corail
        case .enCours: return .or
        case .resolu: return .turquoise
        case .ferme: return .lavande
        }
    }

    var icone: String {
        switch self {
        case .nouveau: return "sparkles"
        case .enCours: return "clock"
        case .resolu: return "checkmark.circle"
        case .ferme: return "lock"
        }
    }
}

extension PrioriteTicket {
    var titre: LocalizedStringKey {
        switch self {
        case .basse: return "priorite.basse"
        case .moyenne: return "priorite.moyenne"
        case .haute: return "priorite.haute"
        case .critique: return "priorite.critique"
        }
    }
}

extension CategorieTicket {
    var titre: LocalizedStringKey {
        switch self {
        case .materiel: return "categorie.materiel"
        case .logiciel: return "categorie.logiciel"
        case .reseau: return "categorie.reseau"
        case .compteUtilisateur: return "categorie.compteUtilisateur"
        case .imprimante: return "categorie.imprimante"
        case .autre: return "categorie.autre"
        }
    }
}

extension OptionTri {
    var titre: LocalizedStringKey {
        switch self {
        case .plusRecent: return "tri.plusRecent"
        case .plusAncien: return "tri.plusAncien"
        case .prioriteCroissante: return "tri.prioriteCroissante"
        case .prioriteDecroissante: return "tri.prioriteDecroissante"
        }
    }
}

extension ModeAffichage {
    var titre: LocalizedStringKey {
        switch self {
        case .liste: return "mode.liste"
        case .carte: return "mode.carte"
        }
    }
}

extension Ticket {
    /// La coordonnée pour Map/Marker, ou nil si la demande n'a pas de position.
    var coordonnee: CLLocationCoordinate2D? {
        guard let latitude, let longitude else {
            return nil
        }
        return CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}
