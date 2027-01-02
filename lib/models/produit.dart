class Produit {
  final String nom, marque, categorie, description, imageUrl;
  final List<String> avantages;
  final double prix; // prix avant remise
  final int remise; // pourcentage, 0 = aucune remise

  const Produit({
    required this.nom,
    required this.marque,
    required this.categorie,
    required this.description,
    required this.avantages,
    required this.prix,
    this.remise = 0, // valeur par défaut
    this.imageUrl = '',
  });

  // Getter : prix calculé, jamais enregistré en double
  double get prixFinal => prix * (1 - remise / 100);
}