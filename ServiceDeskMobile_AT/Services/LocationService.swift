//
//  LocationService.swift
//  ServiceDeskMobile_AT
//
//  Created by Arielle Talabert on 28.11.2026.
//

//  Seul endroit de l'app qui utilise Core Location.
//  Basé sur le LocationService des notes du prof (section 5).
//

import Foundation
import CoreLocation
import Observation

@Observable
final class LocationService: NSObject, CLLocationManagerDelegate {

    //Le gestionnaire est gardé dans une propriété :
    //un gestionnaire local serait libéré et le délégué ne serait jamais appelé.
    private let manager = CLLocationManager()

    private(set) var latitude: Double?
    private(set) var longitude: Double?
    private(set) var statut: CLAuthorizationStatus = .notDetermined
    private(set) var rechercheEnCours = false

    /// Clé du String Catalog (ex. "localisation.erreur.refusee"), ou nil.
    private(set) var messageErreur: String?

    // C'est vrai si l'utilisateur a demandé sa position avant d'avoir répondu à l'autorisation.
    private var demandeEnAttente = false

    override init() {
        super.init()
        manager.delegate = self   // le délégué est "weak" : aucun cycle de références
        manager.desiredAccuracy = kCLLocationAccuracyNearestTenMeters
        statut = manager.authorizationStatus
    }

    /// Demande UNE position (requestLocation : faible consommation d'énergie).
    func demanderPosition() {
        messageErreur = nil

        switch manager.authorizationStatus {
        case .notDetermined:
            demandeEnAttente = true
            // autorisation « pendant l'utilisation »
            manager.requestWhenInUseAuthorization()

        case .authorizedWhenInUse, .authorizedAlways:
            rechercheEnCours = true
            manager.requestLocation()

        case .denied, .restricted:
            messageErreur = "localisation.erreur.refusee"

        @unknown default:
            messageErreur = "localisation.erreur.indisponible"
        }
    }

   

    // Appelée quand l'utilisateur répond à la demande d'autorisation (ou change Réglages).
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        statut = manager.authorizationStatus

        switch statut {
        case .authorizedWhenInUse, .authorizedAlways:
            if demandeEnAttente {
                demandeEnAttente = false
                rechercheEnCours = true
                manager.requestLocation()
            }

        case .denied, .restricted:
            demandeEnAttente = false
            rechercheEnCours = false
            messageErreur = "localisation.erreur.refusee"

        default:
            break
        }
    }

    // Appelée quand une position est reçue.
    func locationManager(
        _ manager: CLLocationManager,
        didUpdateLocations locations: [CLLocation]
    ) {
        rechercheEnCours = false

        // On ignore les mesures invalides (précision négative)
        guard let derniere = locations.last, derniere.horizontalAccuracy >= 0 else {
            return
        }

        latitude = derniere.coordinate.latitude
        longitude = derniere.coordinate.longitude
        messageErreur = nil
    }

    // Appelée si la position ne peut pas être obtenue : pas de plantage, un message.
    func locationManager(
        _ manager: CLLocationManager,
        didFailWithError error: Error
    ) {
        rechercheEnCours = false
        messageErreur = "localisation.erreur.indisponible"
    }
}
