import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../services/auth_service.dart';

// StatelessWidget : cet écran n'a pas de valeur interne qui change
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // E-mail de l'utilisateur connecté
    // "?." : ne pas planter si la valeur est null
    // "??" : valeur de remplacement si null
    final email = FirebaseAuth.instance.currentUser?.email ?? '';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Accueil'),
        actions: [
          // Bouton de déconnexion en haut à droite
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => AuthService().signOut(),
          ),
        ],
      ),
      // "$email" insère la variable dans le texte
      body: Center(child: Text('Bienvenue $email')),
    );
  }
}