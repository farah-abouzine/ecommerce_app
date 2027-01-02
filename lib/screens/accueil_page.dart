import 'package:flutter/material.dart';
import '../models/produit.dart';
import '../widgets/product_card.dart';

// Données fictives, à remplacer par Firestore
const produits = [
  Produit(
    nom: 'Crème hydratante',
    marque: 'Marque A',
    categorie: 'Visage',
    description: 'Crème de jour pour le visage.',
    avantages: ['Texture légère', 'Usage quotidien'],
    prix: 120,
    remise: 20,
  ),
  Produit(
    nom: 'Shampooing doux',
    marque: 'Marque B',
    categorie: 'Cheveux',
    description: 'Shampooing pour un lavage fréquent.',
    avantages: ['Parfum discret', 'Format 400 ml'],
    prix: 75,
  ),
  Produit(
    nom: 'Lait pour bébé',
    marque: 'Marque A',
    categorie: 'Bébé',
    description: 'Lait de toilette pour bébé.',
    avantages: ['Sans rinçage', 'Flacon pompe'],
    prix: 90,
    remise: 10,
  ),
];

class AccueilPage extends StatefulWidget {
  const AccueilPage({super.key});

  @override
  State<AccueilPage> createState() => _AccueilPageState();
}

class _AccueilPageState extends State<AccueilPage> {
  String _categorie = 'Tous'; // filtre actif

  // Affiche le détail du produit en bas de l'écran
  void _detail(Produit p) {
    showModalBottomSheet(
      context: context,
      builder: (context) => ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(p.nom, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text(p.description),
          const SizedBox(height: 16),
          const Text('Avantages'),
          // "..." insère chaque élément de la liste
          ...p.avantages.map((a) => Text('• $a')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Garde les produits de la catégorie choisie
    final liste = produits
        .where((p) => _categorie == 'Tous' || p.categorie == _categorie)
        .toList();

    return Column(
      children: [
        const SizedBox(height: 8),
        // Boutons de filtre ; Wrap passe à la ligne si nécessaire
        Wrap(
          spacing: 8,
          children: ['Tous', 'Visage', 'Cheveux', 'Bébé']
              .map((c) => ChoiceChip(
                    label: Text(c),
                    selected: _categorie == c,
                    onSelected: (_) => setState(() => _categorie = c),
                  ))
              .toList(),
        ),
        Expanded(
          // Grille : le nombre de colonnes suit la largeur
          child: GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 220, // largeur max d'une carte
              childAspectRatio: 0.72, // largeur / hauteur
            ),
            itemCount: liste.length,
            itemBuilder: (context, i) => ProductCard(
              produit: liste[i],
              onTap: () => _detail(liste[i]),
            ),
          ),
        ),
      ],
    );
  }
}