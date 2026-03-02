class UserModel {
  final int _identifiant;
  String _nomComplet;
  String _adresseEmail;
  String _nomEntreprise;

  UserModel({
    required int identifiant,
    required String nomComplet,
    required String adresseEmail,
    required String nomEntreprise,
  }) : _identifiant = identifiant,
       _nomComplet = nomComplet,
       _adresseEmail = adresseEmail,
       _nomEntreprise = nomEntreprise {
    //! regles metier
    _validationIdantifiant(_identifiant);
    _validationNomComplet(_nomComplet);
    _validationAdresseEmail(_adresseEmail);
    _validationNomEntreprise(_nomEntreprise);
  }

  //! regles metier privees
  _validationIdantifiant(int identifiant) {
    if (identifiant < 0) {
      throw Exception("L'identifiant ne doit pas etre inferieur a 0");
    }
  }

  _validationNomComplet(String nomComplet) {
    if (nomComplet.trim().isEmpty) {
      throw Exception("Le nom ne doit pas etre vide");
    }
  }

  _validationAdresseEmail(String adresseEmail) {
    if (adresseEmail.trim().contains("@")) {
      throw Exception("L'adresse email doit contenir un @");
    }
  }

  _validationNomEntreprise(String nomEntreprise) {
    if (nomEntreprise.trim().isEmpty) {
      throw Exception("Le nom de l'entreprise ne doit pas etre vide");
    }
  }

  //! getters
  int get identifiant => _identifiant;
  String get nomComplet => _nomComplet;
  String get adresseEmail => _adresseEmail;
  String get nomEntreprise => _nomEntreprise;

  //! les methodes metier
  void ChangerNomComplet(String nouveauNomComplet) {
    _validationNomComplet(nouveauNomComplet);
    _nomComplet = nouveauNomComplet;
  }

  void ChangerAdresseEmail(String nouvelleAdresseEmail) {
    _validationAdresseEmail(nouvelleAdresseEmail);
    _adresseEmail = nouvelleAdresseEmail;
  }

  void ChangerNomEntreprise(String nouveauNomEntreprise) {
    _validationNomEntreprise(nouveauNomEntreprise);
    _nomEntreprise = nouveauNomEntreprise;
  }
}
