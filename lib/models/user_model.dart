class UserModel {
  final int _identifiant;
  String _nomComplet;
  String _nomUtilisateur;
  String _adresseEmail;

  UserModel({
    required int identifiant,
    required String nomComplet,
    required String adresseEmail,
    required String nomUtilisateur,
  }) : _identifiant = identifiant,
       _nomComplet = nomComplet,
       _adresseEmail = adresseEmail,
       _nomUtilisateur = nomUtilisateur {
    //! regles metier
    _validationIdantifiant(_identifiant);
    _validationNomComplet(_nomComplet);
    _validationAdresseEmail(_adresseEmail);
    _validationNomUtilisateur(_nomUtilisateur);
  }

  //! regles metier privees
  _validationIdantifiant(int identifiant) {
    if (identifiant < 0) {
      throw Exception("L'identifiant ne doit pas etre inferieur a 0");
    }
  }

  void _validationNomComplet(String nomComplet) {
    if (nomComplet.trim().isEmpty) {
      throw Exception("Le nom ne doit pas etre vide");
    }
  }

  void _validationAdresseEmail(String adresseEmail) {
    if (adresseEmail.trim().contains("@")) {
      throw Exception("L'adresse email doit contenir un @");
    }
  }

  void _validationNomUtilisateur(String nomUtilisateur) {
    if (nomUtilisateur.trim().isEmpty) {
      throw Exception("Le nom d'utilisateur ne doit pas etre vide");
    }
  }

  //! getters
  int get identifiant => _identifiant;
  String get nomComplet => _nomComplet;
  String get adresseEmail => _adresseEmail;
  String get nomUtilisateur => _nomUtilisateur;

  //! les methodes metier
  void ChangerNomComplet(String nouveauNomComplet) {
    _validationNomComplet(nouveauNomComplet);
    _nomComplet = nouveauNomComplet;
  }

  void ChangerAdresseEmail(String nouvelleAdresseEmail) {
    _validationAdresseEmail(nouvelleAdresseEmail);
    _adresseEmail = nouvelleAdresseEmail;
  }

  void ChangerNomUtilisateur(String nouveauNomUtilisateur) {
    _validationNomUtilisateur(nouveauNomUtilisateur);
    _nomUtilisateur = nouveauNomUtilisateur;
  }
}
