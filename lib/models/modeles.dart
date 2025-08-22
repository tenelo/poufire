class Utilisateur {
  final String nom;
  final String sexe; // 'Homme' ou 'Femme'
  final String telephone;

  Utilisateur({required this.nom, required this.sexe, required this.telephone});
}

// MODEL POUR TEST
Utilisateur jean = Utilisateur(
  nom: 'Yéo Jean',
  sexe: 'Homme',
  telephone: '0123456789',
);
