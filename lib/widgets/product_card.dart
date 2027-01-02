import 'package:flutter/material.dart';
import '../models/produit.dart';

// Carte d'un produit, réutilisable dans toutes les listes
class ProductCard extends StatelessWidget {
  final Produit produit;
  final VoidCallback onTap; // action au clic

  const ProductCard({super.key, required this.produit, required this.onTap});

  // Image du web, ou icône si elle est absente ou introuvable
  Widget _image() {
    const icone = Icon(Icons.local_pharmacy, size: 64, color: Colors.teal);
    if (produit.imageUrl.isEmpty) return icone;
    return Image.network(produit.imageUrl,
        errorBuilder: (context, error, stack) => icone);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias, // respecte les coins arrondis
      child: InkWell( // rend la carte cliquable
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                // Stack : superpose le badge sur l'image
                child: Stack(
                  children: [
                    Center(child: _image()),
                    if (produit.remise > 0) // badge seulement si remise
                      Positioned(
                        top: 0,
                        right: 0,
                        child: Badge(
                          backgroundColor: Colors.red,
                          label: Text('-${produit.remise} %'),
                        ),
                      ),
                  ],
                ),
              ),
              Text(produit.nom,
                  maxLines: 1, overflow: TextOverflow.ellipsis),
              Text(produit.marque, style: const TextStyle(color: Colors.grey)),
              if (produit.remise > 0) // ancien prix barré
                Text('${produit.prix.toStringAsFixed(2)} DH',
                    style: const TextStyle(
                        decoration: TextDecoration.lineThrough)),
              Text('${produit.prixFinal.toStringAsFixed(2)} DH',
                  style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}
