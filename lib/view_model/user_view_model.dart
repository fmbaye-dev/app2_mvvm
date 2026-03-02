import 'package:app2_mvvm/models/user_model.dart';
import 'package:app2_mvvm/repositories/user_repository.dart';

//! sans utiliser provider
class UserViewModel {
  final UserRepository repository;

  UserViewModel(this.repository);

  //! declaration des variables d'etat qui gere l'affichage
  List<UserModel> utilisateurs = [];

  String? erreur;

  bool isLoading = false;

  Future<void> chargementUtilisateurs() async {
    erreur = null;
    isLoading = true;
    try {
      utilisateurs = await repository.fetchAllUsers();
      isLoading = false;
    } catch (e) {
      erreur = e.toString();
      isLoading = false;
    } finally {
      isLoading = false;
    }
  }
}
