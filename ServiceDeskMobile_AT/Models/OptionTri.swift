//
//  OptionTri.swift
//  
//
//  Created by Arielle Talabert on 19.10.2026.
//
import Foundation

enum OptionTri: String, CaseIterable, Identifiable{
    case plusRecent, plusAncien, prioriteCroissante, prioriteDecroissante
    
    var id: String{
        rawValue
    }
    
    var titre: String{
        switch self{
        case .plusRecent: return "Plus Recent"
        case .plusAncien: return "Plus Ancien"
        case .prioriteCroissante: return "prioriteCroissante"
        case .prioriteDecroissante: return "prioriteDecroissante"
        }
    }
}
