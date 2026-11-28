//
//  ModeAffichage.swift
//  ServiceDeskMobile_AT
//
//  Created by Arielle Talabert on 28.11.2026.
//

import Foundation

// Les deux modes de la section Demandes (Picker segmenté).
// Comme ModeAffichage dans l'exemple @AppStorage du prof.
enum ModeAffichage: String, CaseIterable, Identifiable {
    case liste
    case carte

    var id: String { rawValue }
}
