//
//  PreferencesService.swift
//  
//
//  Created by Arielle Talabert on 19.10.2026.
//

import Foundation

struct PreferencesService {
    private let store = JSONStore(nomFichier: "preferences.json")
    
    func charger() -> Preferences {
        store.charger(Preferences.self) ?? Preferences()
    }
        
    @discardableResult
    func sauvegarder (_ preferences: Preferences) -> Bool {
        store.sauvegarder(preferences)
    }
}
