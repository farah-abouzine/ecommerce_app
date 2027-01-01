import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'firebase_options.dart'; // généré par flutterfire configure
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'services/auth_service.dart';

// Point d'entrée de l'application
Future<void> main() async {
  // Prépare Flutter avant tout appel asynchrone
  WidgetsFlutterBinding.ensureInitialized();

  // Connecte l'application à Firebase (configuration Web ou Android)
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp()); // Affiche l'application
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Parapharmacie', // titre de l'onglet
      debugShowCheckedModeBanner: false, // cache le bandeau "Debug"
      theme: ThemeData(colorSchemeSeed: Colors.teal), // couleur principale

      // StreamBuilder se reconstruit à chaque connexion ou déconnexion
      home: StreamBuilder<User?>(
        stream: AuthService().userChanges,
        builder: (context, snapshot) {
          // En attente de la réponse de Firebase
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          // Connecté : accueil. Sinon : connexion.
          return snapshot.hasData ? const HomeScreen() : const LoginScreen();
        },
      ),
    );
  }
}