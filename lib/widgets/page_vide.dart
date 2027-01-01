import 'package:flutter/material.dart';

// Écran provisoire : une icône et un titre au centre
class PageVide extends StatelessWidget {
  final String titre; // texte affiché
  final IconData icone; // icône affichée

  // "required" : ces deux valeurs sont obligatoires
  const PageVide({super.key, required this.titre, required this.icone});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min, // centre le contenu verticalement
        children: [
          Icon(icone, size: 64, color: Theme.of(context).colorScheme.primary),
          const SizedBox(height: 12), // espace
          Text('$titre : bientôt disponible'),
        ],
      ),
    );
  }
}
