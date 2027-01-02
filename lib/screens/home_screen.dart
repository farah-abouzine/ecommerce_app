import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../widgets/page_vide.dart';
import 'accueil_page.dart'; // écran d'accueil
import 'profil_page.dart'; // à ajouter avec les imports
// StatefulWidget : l'onglet sélectionné change
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0; // numéro de l'onglet actif (0 = Accueil)

  // Titres de la barre du haut, dans l'ordre des onglets
  final _titres = const ['Accueil', 'Marques', 'Favoris', 'Panier', 'Profil'];

  // Un écran par onglet, dans le même ordre
  final _pages = const [
    AccueilPage(),
    PageVide(titre: 'Marques', icone: Icons.sell),
    PageVide(titre: 'Favoris', icone: Icons.favorite),
    PageVide(titre: 'Panier', icone: Icons.shopping_cart),
ProfilPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titres[_index]),
        actions: [
          // Déconnexion (sera déplacée dans le Profil)
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Se déconnecter',
            onPressed: () => AuthService().signOut(),
          ),
        ],
      ),
      body: _pages[_index], // affiche l'écran de l'onglet actif

      // Barre de navigation en bas
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        // Au clic : mémorise l'onglet et redessine l'écran
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Accueil'),
          NavigationDestination(icon: Icon(Icons.sell), label: 'Marques'),
          NavigationDestination(icon: Icon(Icons.favorite), label: 'Favoris'),
          NavigationDestination(
              icon: Icon(Icons.shopping_cart), label: 'Panier'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}