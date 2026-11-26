//
//  StatutTicketCouleur.swift
//  ServiceDeskMobile_AT
//
//  Created by Arielle Talabert (Étudiant) on 2026-10-20.
//

import SwiftUI


extension StatutTicket {
    var couleur: Color {
        switch self {
        case .nouveau:
            return .teal
            
        case .enCours:
            return .yellow
        case .resolu:
            return .green
        case .ferme:
            return .red
            
        }
    }
}
