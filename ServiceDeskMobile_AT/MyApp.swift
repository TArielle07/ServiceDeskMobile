import SwiftUI

@main
struct MyApp: App {

    // Les ViewModels sont créés UNE seule fois, au lancement de l'app
    @State private var ticketsViewModel = TicketsViewModel()
    @State private var preferencesViewModel = PreferencesViewModel()

    var body: some Scene {
        WindowGroup {
            RacineView(
                ticketsViewModel: ticketsViewModel,
                preferencesViewModel: preferencesViewModel
            )
            // Mode nuit appliqué à toute l'app
            .preferredColorScheme(preferencesViewModel.modeNuit ? .dark : .light)
        }
    }
}
