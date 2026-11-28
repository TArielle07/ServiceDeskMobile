import SwiftUI

@main
struct MyApp: App {
    
    // Les comptes sont chargés UNE seule fois, au lancement de l'app
    @State private var authViewModel = AuthViewModel()
    
    // Préférences globales (restent les mêmes quand un autre utilisateur se connecte)
    @AppStorage(Cle.langue) private var langue = "fr"
    @AppStorage(Cle.modeSombre) private var modeSombre = false
    
    var body: some Scene {
        WindowGroup {
            RacineView(authViewModel: authViewModel)
            // Langue appliquée à toute l'app, sans redémarrage
                .environment(\.locale, Locale(identifier: langue))
            // Mode sombre appliqué à toute l'app
                .preferredColorScheme(modeSombre ? .dark : .light)
        }
    }
}

enum Cle {
    static let langue = "langue"
    static let modeSombre = "modeSombre"
    static let utilisateurConnecteID = "utilisateurConnecteID"
}
