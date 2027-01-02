import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class ProfilPage extends StatefulWidget {
  const ProfilPage({super.key});

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  // Un contrôleur par champ de saisie
  final _nom = TextEditingController();
  final _telephone = TextEditingController();
  final _adresse = TextEditingController();
  String _email = '';
  bool _loading = true; // vrai pendant la lecture

  // Exécuté une seule fois, à l'ouverture de l'écran
  @override
  void initState() {
    super.initState();
    _charger();
  }

  // Remplit les champs avec les données de Firestore
  Future<void> _charger() async {
    try {
      final data = await AuthService().getProfile();
      if (!mounted) return; // l'écran a été fermé
      _nom.text = data['nom'] ?? '';
      _telephone.text = data['telephone'] ?? '';
      _adresse.text = data['adresse'] ?? '';
      _email = data['email'] ?? '';
    } catch (e) {
      _message('Impossible de charger le profil');
    }
    if (mounted) setState(() => _loading = false);
  }

  Future<void> _enregistrer() async {
    try {
      await AuthService().updateProfile(
          _nom.text.trim(), _telephone.text.trim(), _adresse.text.trim());
      _message('Profil enregistré');
    } catch (e) {
      _message("Échec de l'enregistrement");
    }
  }

  // Petit message en bas de l'écran
  void _message(String texte) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(texte)));
  }

  // Libère la mémoire
  @override
  void dispose() {
    _nom.dispose();
    _telephone.dispose();
    _adresse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return const Center(child: CircularProgressIndicator());

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 400), // largeur max
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const CircleAvatar(radius: 40, child: Icon(Icons.person, size: 40)),
            const SizedBox(height: 8),
            Text(_email, textAlign: TextAlign.center),
            TextField(
              controller: _nom,
              decoration: const InputDecoration(labelText: 'Nom'),
            ),
            TextField(
              controller: _telephone,
              decoration: const InputDecoration(labelText: 'Téléphone'),
              keyboardType: TextInputType.phone,
            ),
            TextField(
              controller: _adresse,
              decoration: const InputDecoration(labelText: 'Adresse'),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _enregistrer,
              child: const Text('Enregistrer'),
            ),
          ],
        ),
      ),
    );
  }
}