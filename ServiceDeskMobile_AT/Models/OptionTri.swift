//
//  OptionTri.swift
//  
//
//  Created by Arielle Talabert on 19.10.2026.
//
import Foundation

// Les critères de tri de la liste.
// V2 : le texte affiché (traduit) est maintenant dans Views/Ticket+Affichage.swift.
enum OptionTri: String, CaseIterable, Identifiable {
    case plusRecent, plusAncien, prioriteCroissante, prioriteDecroissante

    var id: String { rawValue }
}
