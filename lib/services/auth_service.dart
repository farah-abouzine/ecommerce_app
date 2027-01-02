// Bibliothèques : base de données et authentification
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

// Toute la logique des comptes et des profils
class AuthService {
  final _auth = FirebaseAuth.instance;
  final _db = FirebaseFirestore.instance;

  // Signale chaque connexion ou déconnexion
  Stream<User?> get userChanges => _auth.authStateChanges();

  // Inscription : crée le compte puis le profil
  Future<void> signUp(String nom, String email, String password) async {
    final cred = await _auth.createUserWithEmailAndPassword(
        email: email, password: password);
    await _db.collection('users').doc(cred.user!.uid).set({
      'nom': nom,
      'email': email,
      'role': 'client', // rôle par défaut
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  // Connexion
  Future<void> signIn(String email, String password) =>
      _auth.signInWithEmailAndPassword(email: email, password: password);

  // Déconnexion
  Future<void> signOut() => _auth.signOut();

  // Lit le profil de l'utilisateur connecté
  Future<Map<String, dynamic>> getProfile() async {
    final doc =
        await _db.collection('users').doc(_auth.currentUser!.uid).get();
    return doc.data() ?? {}; // objet vide si absent
  }

  // Modifie le profil ; le rôle reste inchangé
  Future<void> updateProfile(String nom, String telephone, String adresse) =>
      _db.collection('users').doc(_auth.currentUser!.uid).update({
        'nom': nom,
        'telephone': telephone,
        'adresse': adresse,
      });
}