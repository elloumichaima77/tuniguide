# 🇹🇳 TuniGuide

**TuniGuide** est une application mobile Flutter pour découvrir les plus beaux sites touristiques de Tunisie : sites historiques, plages et villages côtiers, désert et ksour du Sud. On y cherche une destination, on la filtre par catégorie, on la met en favori, on l'ouvre sur la carte, on la partage et on laisse un avis.

Projet réalisé en binôme dans le cadre du cours de développement mobile Flutter.

## Aperçu

<!-- Ajoutez vos captures d'écran dans docs/screenshots/ puis décommentez : -->
<!--
| Accueil | Détail | Avis | Favoris |
|---|---|---|---|
| ![Accueil](docs/screenshots/home.png) | ![Détail](docs/screenshots/detail.png) | ![Avis](docs/screenshots/review.png) | ![Favoris](docs/screenshots/favorites.png) |
-->

## Fonctionnalités

- **Recherche en direct** d'une destination par son nom.
- **Filtres par catégorie** : Histoire, Mer, Désert (une couleur par catégorie).
- **Fiche détaillée** avec photo, description, avis des visiteurs.
- **Favoris** : ajout ou retrait depuis l'accueil, la fiche ou l'écran Favoris.
- **Avis** : commentaire, note (Moyen / Bien / Excellent) et recommandation.
- **Carte** : ouverture de l'emplacement dans Google Maps.
- **Partage** du lieu via la feuille de partage du téléphone.

### Gestes sur les cartes de l'accueil

| Geste | Action |
|---|---|
| Appui simple | Ouvre la fiche de la destination |
| Double appui | Ajoute ou retire des favoris |
| Appui prolongé | Affiche un aperçu rapide (bottom sheet) |
| Balayage vers la gauche (écran Favoris) | Retire le favori |

## Structure du projet

```
lib/
├── main.dart                    # Point d'entrée et MaterialApp
├── theme/
│   └── app_theme.dart           # Couleurs et thème global
├── models/
│   └── destination.dart         # Modèles Destination et Review
├── data/
│   └── destinations.dart        # Liste des destinations
├── screens/
│   ├── home_screen.dart         # Accueil : recherche, filtres, grille
│   ├── detail_screen.dart       # Fiche d'une destination
│   ├── review_screen.dart       # Formulaire d'avis
│   └── favorites_screen.dart    # Liste des favoris
├── models/
│ ├── destination.dart           # Modèle Destination
│ └── review.dart                # Modèle Review (avis)
...
└── widgets/
    ├── destination_card.dart    # Carte de destination (GestureDetector)
    ├── category_badge.dart      # Pastille de catégorie
    ├── action_button.dart       # Bouton rond Favori / Carte / Partager
    └── review_tile.dart         # Affichage d'un avis
test/
└── widget_test.dart             # Tests de l'accueil
assets/
└── images/                      # Photos des destinations
```

## Concepts Flutter mis en œuvre

- **StatelessWidget / StatefulWidget** : `DestinationCard`, `CategoryBadge` (statiques) et les écrans interactifs (`setState`).
- **Mise en page** : `Row`, `Column`, `Stack`, `Padding`, `Container`, `ListView`, `GridView`.
- **Formulaires et saisie** : `TextField`, `RadioListTile`, `CheckboxListTile`, `ElevatedButton`, `TextButton`.
- **Événements et gestes** : `onPressed`, `onChanged`, `onTap`, `onDoubleTap`, `onLongPress`, `InkWell`, `Dismissible`.
- **Navigation** : `Navigator.push` / `Navigator.pop`, avec passage d'objets `Destination` par le constructeur et retour d'un objet `Review`.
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

> Le dépôt ne contient que `lib/`, `assets/` et `pubspec.yaml` : la commande `flutter create` recrée les dossiers de plateforme sans modifier le code.

Pour vérifier le code :

```bash
flutter analyze
```

## Auteurs

Chaima Elloumi et Kmar Hakim – Groupe 4, 3LIG