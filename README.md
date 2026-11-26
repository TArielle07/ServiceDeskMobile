# ServiceDesk Mobile V1
420-249-AH
Programmation iOS 
Projet 1
Arielle Talabert

Application SwiftUI (iOS 17+) pour créer et suivre des demandes de support informatique.

## Organisation du projet (MVVM)

| Couche | Fichiers | Rôle |
|---|---|---|
| **Models** | `Ticket`, `CategorieTicket`, `PrioriteTicket`, `StatutTicket` (fournis), `Preferences`, `OptionTri` | Données manipulées par toutes les couches |
| **Services** | `JSONStore`, `DonneesDemo` (fournis), `TicketService`, `PreferencesService` | Seuls à lire et écrire les fichiers JSON |
| **ViewModels** | `TicketsViewModel`, `PreferencesViewModel`, `FormulaireTicketViewModel` | État des écrans et logique de l'application |
| **Views** | `RacineView`, `AccueilView`, `ListeTicketsView`, `TicketRowView`, `DetailTicketView`, `FormulaireTicketView`, `ParametresView`, `StatutTicketCouleur` | Affichage, saisie et navigation seulement |

Chemin d'une action : **Vue → ViewModel → Service → JSONStore → fichier JSON**.

- `TicketsViewModel` : liste des tickets, statistiques, recherche, filtre, tri, ajout, modification, suppression, réinitialisation.
- `PreferencesViewModel` : mode nuit.
- `FormulaireTicketViewModel` : saisie du formulaire (création et modification) et validation du titre.

## Fichiers JSON

| Fichier | Contenu | Service |
|---|---|---|
| `tickets.json` | Tableau complet des tickets | `TicketService` |
| `preferences.json` | Préférences (`modeNuit`) | `PreferencesService` |

- Le tableau complet des tickets est sauvegardé après chaque ajout, modification, suppression ou réinitialisation.
- Le mode nuit est sauvegardé à chaque changement de l'interrupteur.
- Fichier absent ou illisible (`charger` retourne `nil`) : les tickets de démonstration sont utilisés et enregistrés ; les préférences prennent leurs valeurs par défaut. L'application ne plante pas.

## Principaux choix techniques

- **Source unique de vérité** : un seul `TicketsViewModel`, créé dans `MyApp` et partagé par tous les écrans. Les statistiques (`nombreTotal`, `nombre(pour:)`) et la liste affichée (`ticketsAffiches`) sont calculées à partir de la collection, jamais enregistrées à part. L'écran de détail garde seulement l'identifiant du ticket et le relit dans le ViewModel, ce qui affiche les modifications immédiatement.
- **Gestion de l'état**
  - `@State` : ViewModels dans `MyApp`, onglet sélectionné dans `RacineView`, affichage des feuilles, alertes et dialogues, ViewModel du formulaire.
  - `@Binding` : `AccueilView` reçoit l'onglet sélectionné (accès rapide vers Tickets).
  - `@Observable` : les trois ViewModels.
  - `@Bindable` : `ListeTicketsView` (recherche, filtre, tri), `ParametresView` (mode nuit), `FormulaireTicketView` (champs).
- **Structure ou classe** : les modèles et les services sont des structures (types valeur). Les ViewModels sont des classes (type référence partagé par plusieurs écrans).
- **Protocole** : `TicketService` respecte le protocole `StockageTickets` (charger et sauvegarder).
- **Extension** : `StatutTicketCouleur` ajoute une couleur à chaque statut sans modifier le fichier fourni.
- **Recherche, filtre et tri** : `filter` (titre ou description, sans tenir compte des majuscules), `filter` (statut), puis `sorted` (plus récent, plus ancien, priorité croissante ou décroissante). Les trois s'appliquent en même temps.
- **Optionnels** : aucun déballage forcé (`!`). Utilisation de `if let` et `??`.
- **Mémoire (ARC)** : les closures des ViewModels (`filter`, `sorted`, `removeAll`, `firstIndex`) ne sont pas conservées, donc aucun cycle de références.
- **Interface adaptative** : `LazyVGrid` adaptatif, `ViewThatFits`, `frame(maxWidth: .infinity)`, `ScrollView`, `List` et `Form`.
- **Mode nuit** : `.preferredColorScheme` appliqué à la racine de l'application dans `MyApp`.

## Fonctionnalités non réalisées
Aucune.

