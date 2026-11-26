//
//  PreferencesViewModel.swift
//  
//
//  Created by Arielle Talabert on 19.10.2026.
//

import Foundation
import Observation

@Observable
final class PreferencesViewModel{
    
    private(set) var preferences: Preferences
    
    private let service = PreferencesService()
    
    init() {
        preferences = service.charger()
        
    }
    
    var modeNuit: Bool {
        get{
            preferences.modeNuit
        }
        set{
            preferences.modeNuit = newValue
            service.sauvegarder(preferences)
        }
    }
}
