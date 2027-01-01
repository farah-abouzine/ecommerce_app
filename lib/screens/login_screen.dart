import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../services/auth_service.dart'; // ".." = remonter d'un dossier

// StatefulWidget : l'écran peut changer (mode, chargement)
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>(); // pour valider le formulaire
  final _nom = TextEditingController(); // lit le texte saisi
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _isLogin = true; // true = connexion, false = inscription
  bool _loading = false; // évite les doubles clics

  // Libère la mémoire quand l'écran est détruit
  @override
  void dispose() {
    _nom.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return; // champs invalides
    setState(() => _loading = true); // redessine l'écran
    try {
      if (_isLogin) {
        await AuthService().signIn(_email.text.trim(), _password.text);
      } else {
        await AuthService().signUp(
            _nom.text.trim(), _email.text.trim(), _password.text);
      }
    } on FirebaseAuthException catch (e) {
      // Traduit le code d'erreur en message clair
      final message = switch (e.code) {
        'invalid-credential' => 'E-mail ou mot de passe incorrect',
        'email-already-in-use' => 'Cet e-mail est déjà utilisé',
        'weak-password' => 'Mot de passe trop faible',
        'invalid-email' => 'E-mail invalide',
        _ => 'Erreur : ${e.code}', // tous les autres cas
      };
      if (mounted) { // l'écran existe-t-il encore ?
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(message)));
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }
  @override
  Widget build(BuildContext context) {
    // Couleur principale définie dans le thème (teal)
    final couleur = Theme.of(context).colorScheme.primary;

    return Scaffold(
      backgroundColor: Colors.grey.shade100, // fond gris pour voir la boîte
      appBar: AppBar(title: Text(_isLogin ? 'Connexion' : 'Inscription')),
      body: Center(
        // Permet de défiler si l'écran est petit
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24), // marge autour de la boîte
          child: Container(
            constraints: const BoxConstraints(maxWidth: 400), // largeur max
            padding: const EdgeInsets.all(32), // espace intérieur
            // Décoration de la boîte
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20), // coins arrondis
              border: Border.all(
                color: couleur.withValues(alpha: 0.3), // bordure légère
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.12), // ombre douce
                  blurRadius: 24, // flou de l'ombre
                  offset: const Offset(0, 10), // décalage vers le bas
                ),
              ],
            ),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min, // hauteur selon le contenu
                children: [
                  // Icône en haut de la boîte
                  Icon(Icons.local_pharmacy, size: 56, color: couleur),
                  const SizedBox(height: 16),

                  // Champ Nom : inscription seulement
                  if (!_isLogin) ...[
                    TextFormField(
                      key: const ValueKey('nom'),
                      controller: _nom,
                      decoration: _style('Nom', Icons.person),
                      validator: (v) =>
                          v!.trim().isEmpty ? 'Entrez votre nom' : null,
                    ),
                    const SizedBox(height: 16),
                  ],

                  // Champ E-mail
                  TextFormField(
                    key: const ValueKey('email'),
                    controller: _email,
                    decoration: _style('E-mail', Icons.email),
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) =>
                        v!.contains('@') ? null : 'E-mail invalide',
                  ),
                  const SizedBox(height: 16),

                  // Champ Mot de passe
                  TextFormField(
                    key: const ValueKey('password'),
                    controller: _password,
                    decoration: _style('Mot de passe', Icons.lock),
                    obscureText: true, // masque la saisie
                    validator: (v) =>
                        v!.length < 6 ? '6 caractères minimum' : null,
                  ),
                  const SizedBox(height: 24),

                  // Bouton principal sur toute la largeur
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: FilledButton(
                      onPressed: _loading ? null : _submit,
                      child: Text(_isLogin ? 'Se connecter' : "S'inscrire"),
                    ),
                  ),

                  // Bascule connexion / inscription
                  TextButton(
                    onPressed: () => setState(() => _isLogin = !_isLogin),
                    child: Text(_isLogin
                        ? 'Créer un compte'
                        : "J'ai déjà un compte"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Style commun aux champs, pour ne pas répéter le code
  InputDecoration _style(String texte, IconData icone) {
    return InputDecoration(
      labelText: texte,
      prefixIcon: Icon(icone), // icône à gauche
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}