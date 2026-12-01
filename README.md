# ServiceDesk Mobile V2

420-249-AH — Programmation iOS — Projet final
Arielle Talabert · Projet Xcode : `ServiceDeskMobile_AT` · iOS 17+

ServiceDesk Mobile V2 fait évoluer la V1 (Projet 1) : comptes utilisateurs, demandes propres à chaque utilisateur, localisation des demandes, affichage Liste / Carte, profil, français / English.

## Organisation du projet (MVVM)

| Couche | Fichiers | Rôle |
|---|---|---|
| **Models** | `Ticket` (modifié : propriétaire + localisation), `Utilisateur`, `CategorieTicket`, `PrioriteTicket`, `StatutTicket`, `OptionTri`, `ModeAffichage` | Données utilisées par toutes les couches (structures et énumérations, `Codable`) |
| **Services** | `JSONStore`, `DonneesDemo` (modifié), `TicketService`, `UtilisateurService`, `LocationService` | Seuls à lire et écrire les fichiers JSON et à utiliser Core Location |
| **ViewModels** | `AuthViewModel`, `TicketsViewModel`, `FormulaireTicketViewModel` | État des écrans et règles métier |
| **Views** | `RacineView`, `ConnexionView`, `InscriptionView`, `OngletsView`, `AccueilView`, `ListeTicketsView`, `CarteTicketsView`, `TicketRowView`, `DetailTicketView`, `FormulaireTicketView`, `ParametresView`, `ProfilView`, `ModifierProfilView`, `ChangerMotDePasseView`, `Ticket+Affichage` | Affichage, saisie et navigation seulement |

- `AuthViewModel` : comptes, connexion, inscription (validations), profil, changement de mot de passe.
- `TicketsViewModel` : demandes de l'utilisateur connecté, statistiques, recherche, filtre, tri, ajout, modification, suppression, réinitialisation. Une seule collection pour la Liste et la Carte.
- `FormulaireTicketViewModel` : saisie de la demande, localisation (possède un `LocationService`), validations.

## Persistance

| Donnée | Mécanisme | Fichier ou clé |
|---|---|---|
| Comptes utilisateurs | JSON + `Codable` (`UtilisateurService`) | `utilisateurs.json` |
| Demandes (tous les utilisateurs, chacune avec `proprietaireId`) | JSON + `Codable` (`TicketService`) | `tickets.json` |
| Langue | `@AppStorage` | `langue` (`"fr"` ou `"en"`) |
| Mode sombre | `@AppStorage` | `modeSombre` |
| Session active | `@AppStorage` | `utilisateurConnecteID` (identifiant seulement, jamais le mot de passe) |

- Les fichiers sont lus et écrits seulement par les services, avec le `JSONStore` fourni.
- Fichier absent ou illisible : liste vide, sans plantage. Un nouveau compte démarre sans demande.
- Le fichier de préférences du Projet 1 (`preferences.json`) est remplacé par `@AppStorage`.
- Au lancement, `RacineView` cherche le compte qui correspond à `utilisateurConnecteID` : s'il existe, l'application s'ouvre directement ; sinon, l'écran de connexion s'affiche. La déconnexion vide seulement cet identifiant.

## @AppStorage et String Catalog

- Les clés `@AppStorage` sont regroupées dans `enum Cle` (fichier `MyApp.swift`).
- `MyApp` applique la langue (`.environment(\.locale, …)`) et l'apparence (`.preferredColorScheme`) à toute l'application, sans redémarrage. Ces préférences sont globales : elles restent les mêmes quand un autre utilisateur se connecte.
- Tous les textes visibles sont des clés de `Localizable.xcstrings` (français et English), par exemple `onglet.demandes` → « Demandes » / « Requests ».
- Les libellés des catégories, priorités, statuts, tris et modes sont traduits avec des extensions (`Ticket+Affichage.swift`).
- Les messages d'erreur retournés par les ViewModels et le service de localisation sont des clés du catalogue, affichées avec `LocalizedStringKey`.
- Les données saisies (titre, description, nom, emplacement) ne sont pas traduites.

## Fonctionnalités ajoutées dans la V2

- Création de compte avec validations (champs obligatoires, format du courriel, mots de passe identiques, courriel unique sans tenir compte de la casse), connexion, déconnexion, session conservée au redémarrage.
- Demandes propres à chaque utilisateur : liste, carte, tableau de bord (avec le prénom), recherche, filtre, tri, modification, suppression et réinitialisation limités à l'utilisateur connecté.
- Localisation d'une demande avec Core Location (`requestWhenInUseAuthorization`, `requestLocation`) : position tentée automatiquement à la création, bouton « Utiliser ma position actuelle » à la création et à la modification. Sans position (refus, erreur), un bâtiment ou un local est obligatoire.
- Section Demandes : Picker segmenté Liste / Carte (Liste par défaut), marqueurs `Map` pour les demandes avec coordonnées, fiche d'information à la sélection et « Voir le détail » vers la même vue de détail.
- Profil en lecture seule (prénom, nom, courriel). « Modifier le profil » et « Changer le mot de passe » s'ouvrent dans une `.sheet` : rien n'est enregistré avant « Enregistrer ».
- Accueil : statuts en bandes pleine largeur (icône, nom, nombre), boutons « Nouvelle demande » et « Voir mes demandes ».
- Apparence : palette « Pivoine » définie une seule fois (`extension Color` dans `Ticket+Affichage.swift`) : fond rose pâle en mode clair, boutons pivoine et grenat, une couleur par statut (corail, or, turquoise, lavande). Icône d'application personnalisée (ticket avec un cœur).
- Paramètres : profil, mode sombre, langue (Français / English), réinitialisation, déconnexion.
- Interaction tactile : **suppression rapide par balayage** dans la liste (`.onDelete`). Utilité : supprimer une demande sans ouvrir son détail. Le balayage affiche d'abord une alerte de confirmation, comme le bouton Supprimer du détail.

## Fonctionnalités non réalisées

Aucune.
