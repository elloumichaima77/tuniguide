# 🇹🇳 TuniGuide

**TuniGuide** est une application mobile Flutter pour découvrir les plus beaux sites touristiques de Tunisie : sites historiques, plages et villages côtiers, désert et ksour du Sud. On y cherche une destination, on la filtre par catégorie, on la met en favori, on l'ouvre sur la carte, on la partage et on laisse un avis.

Projet réalisé en binôme par **Chaima Elloumi** et **Kmar Hakim** (Groupe 4, 3LIG) dans le cadre du cours de développement mobile Flutter.

## Livrables

| Document | Contenu |
|---|---|
| [Cahier des charges](docs/TuniGuide_Cahier_des_charges.pdf) | Présentation, personas, exigences, modèles de données, structure et navigation |
| [Rapport de présentation](docs/TuniGuide_Rapport_de_presentation.pdf) | Captures d'écran et description de chaque écran |
| [Rapport d'intégration de l'IA](docs/TuniGuide_Rapport_IA.pdf) | Cinq cas d'utilisation de l'IA : prompts, contenu généré, corrections de l'équipe |

## Aperçu

| Accueil | Filtre « Histoire » | Aperçu (appui long) | Fiche détaillée |
|---|---|---|---|
| ![Accueil](docs/screenshots/accueil.png) | ![Filtre](docs/screenshots/filtre.png) | ![Aperçu](docs/screenshots/apercu.png) | ![Détail](docs/screenshots/detail-avis.png) |

| Formulaire d'avis | Validation | Mes favoris | Carte | Partage |
|---|---|---|---|---|
| ![Avis](docs/screenshots/avis.png) | ![Erreur](docs/screenshots/avis-erreur.png) | ![Favoris](docs/screenshots/favoris.png) | ![Carte](docs/screenshots/carte.png) | ![Partage](docs/screenshots/partage.png) |

## Fonctionnalités

- **Recherche en direct** d'une destination par son nom.
- **Filtres par catégorie** : Histoire, Mer, Désert (une couleur par catégorie).
- **Fiche détaillée** avec photo, description et avis des visiteurs.
- **Favoris** : ajout ou retrait depuis l'accueil, la fiche ou l'écran Favoris.
- **Avis** : commentaire, note (Moyen / Bien / Excellent) et recommandation.
- **Carte** : ouverture de l'emplacement dans Google Maps.
- **Partage** du lieu via la feuille de partage du téléphone.

### Gestes

| Geste | Où | Action |
|---|---|---|
| Appui simple | Carte de l'accueil | Ouvre la fiche de la destination |
| Double appui | Carte de l'accueil | Ajoute ou retire des favoris |
| Appui prolongé | Carte de l'accueil | Affiche un aperçu rapide (bottom sheet) |
| Balayage vers la gauche | Écran Favoris | Retire le favori |

## Structure du projet

```
lib/
├── main.dart                    # Point d'entrée et MaterialApp
├── theme/
│   └── app_theme.dart           # Couleurs et thème global
├── models/
│   ├── destination.dart         # Modèle Destination
│   └── review.dart              # Modèle Review (avis)
├── data/
│   └── destinations.dart        # Liste des 8 destinations
├── screens/
│   ├── home_screen.dart         # Accueil : recherche, filtres, grille
│   ├── detail_screen.dart       # Fiche d'une destination
│   ├── review_screen.dart       # Formulaire d'avis
│   └── favorites_screen.dart    # Liste des favoris
└── widgets/
    ├── destination_card.dart    # Carte de destination (GestureDetector)
    ├── category_badge.dart      # Pastille de catégorie
    ├── action_button.dart       # Bouton rond Favori / Carte / Partager
    └── review_tile.dart         # Affichage d'un avis
test/
└── widget_test.dart             # Tests de l'accueil et de la recherche
assets/
└── images/                      # Photos des destinations
docs/                            # Livrables PDF et captures d'écran
```

## Concepts Flutter mis en œuvre

- **StatelessWidget / StatefulWidget** : `DestinationCard`, `CategoryBadge`, `ActionButton`, `ReviewTile` (sans état) et les 4 écrans interactifs (`setState`).
- **Mise en page** : `Row`, `Column`, `Stack`, `Positioned`, `Padding`, `Container`, `Card`.
- **Listes performantes** : `GridView.builder` (accueil) et `ListView.builder` (favoris).
- **Formulaires et saisie** : `TextField`, `RadioListTile` dans un `RadioGroup`, `CheckboxListTile`, `ElevatedButton`, `TextButton`.
- **Événements et gestes** : `onPressed`, `onChanged`, `onTap`, `GestureDetector` (appui, double appui, appui long), `InkWell`, `Dismissible`.
- **Navigation** : `Navigator.push` / `Navigator.pop`, avec passage d'un objet `Destination` par le constructeur et retour d'un objet `Review`.
- **Ressources** : `Image.asset`, icônes Material, thème centralisé (`ThemeData`).
- **API et plugins** : [`url_launcher`](https://pub.dev/packages/url_launcher) (carte) et [`share_plus`](https://pub.dev/packages/share_plus) (partage).

## Installation

**Prérequis** : [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart ^3.13.4), un émulateur Android ou un téléphone connecté.

```bash
git clone https://github.com/elloumichaima77/tuniguide.git
cd tuniguide
flutter create --project-name tuniguide .   # régénère android/, ios/… (non inclus dans le dépôt)
flutter pub get
flutter run
```

> Le dépôt ne contient que `lib/`, `assets/`, `test/` et `pubspec.yaml` : la commande `flutter create` recrée les dossiers de plateforme sans modifier le code existant.

Pour vérifier le code :

```bash
flutter analyze
flutter test
```

## Répartition du travail

| Membre | Tâches |
|---|---|
| **Chaima Elloumi** | Première version de l'application, thème et palette, amélioration visuelle des écrans, README. Le 8 décembre : carte avec `GestureDetector`, grille à deux colonnes, tests automatiques, `.mailmap`. |
| **Kmar Hakim** | Branche et Pull Request « ajout-avis », correction de la grille au démarrage, nouvelles destinations, nettoyage du dépôt. Le 8 décembre : modèle `Review` séparé, widgets `ActionButton` et `ReviewTile`. |
| **Les deux** | Choix du sujet, tests sur l'émulateur, captures d'écran, rapports, relecture des Pull Requests, préparation de l'oral. |

## Utilisation de l'IA

Le code a été généré puis corrigé avec l'aide de Claude (Anthropic). Chaque utilisation est déclarée et analysée dans le [Rapport d'intégration de l'IA](docs/TuniGuide_Rapport_IA.pdf).

## Auteurs

Chaima Elloumi et Kmar Hakim – Groupe 4, 3LIG
