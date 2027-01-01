// Bibliothèques : base de données et authentification
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

// Regroupe toute la logique des comptes, séparée des écrans
class AuthService {
  // Le "_" signifie privé : utilisable seulement dans ce fichier
  final _auth = FirebaseAuth.instance;
  final _db = FirebaseFirestore.instance;

  // Flux qui signale chaque connexion ou déconnexion
  Stream<User?> get userChanges => _auth.authStateChanges();

  // Inscription
  Future<void> signUp(String nom, String email, String password) async {
    // 1. Créer le compte dans Firebase Authentication
    final cred = await _auth.createUserWithEmailAndPassword(
        email: email, password: password);

    // 2. Créer le profil dans Firestore, avec le même identifiant (uid)
    await _db.collection('users').doc(cred.user!.uid).set({
      'nom': nom,
      'email': email,
      'role': 'client', // rôle par défaut
      'createdAt': FieldValue.serverTimestamp(), // heure du serveur
    });
  }

  // Connexion
  Future<void> signIn(String email, String password) =>
      _auth.signInWithEmailAndPassword(email: email, password: password);

  // Déconnexion
  Future<void> signOut() => _auth.signOut();
}