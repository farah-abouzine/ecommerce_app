# Application de parapharmacie

Application e-commerce développée avec Flutter et Firebase
(projet du module Flutter).

## Fonctionnalités disponibles (semaine 1)
- Inscription, connexion, déconnexion
- Gestion du profil
- Navigation à 5 onglets
- Accueil avec filtres et badges de remise (données fictives)

## À venir
- Catalogue dynamique, catégories et marques
- Favoris, panier et commandes
- Administration et localisation

## Technologies
Flutter, Dart, Firebase Authentication, Cloud Firestore, Git

## Lancer le projet
```bash
git clone https://github.com/farah-abouzine/ecommerce_app.git
cd ecommerce_app
flutter pub get
flutter run -d edge
```

## Organisation du code
- `lib/models` : structure des données
- `lib/services` : communication avec Firebase
- `lib/screens` : écrans
- `lib/widgets` : composants réutilisables