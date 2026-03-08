import 'package:app2_mvvm/app_state.dart';
import 'package:app2_mvvm/repositories/api_user_repository.dart';
import 'package:app2_mvvm/view_model/user_view_model.dart';
import 'package:flutter/material.dart';

class PageAccueil extends StatefulWidget {
  const PageAccueil({super.key});

  @override
  State<PageAccueil> createState() => _PageAccueilState();
}

class _PageAccueilState extends State<PageAccueil> {
  late UserViewModel _uvm;

  void initState() {
    super.initState();

    _uvm = UserViewModel(ApiUserRepository());

    _recupereUsers();
  }

  Future<void> _recupereUsers() async {
    setState(() {});
    await _uvm.chargementUtilisateurs();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    print("Reconstruction de l'application");
    return Scaffold(
      appBar: AppBar(
        title: Text("Accueil"),
        actions: [
          IconButton(
            onPressed: () {
              print("passer en mode claire");
              AppState().themeChoisi =
                  ThemeMode.light; //! modification de la variable
              AppState().update(
                () {},
              ); //! permet de rebuilder toutes les pages abonnees
            },
            icon: Icon(Icons.light_mode),
          ),

          IconButton(
            onPressed: () {
              print("passer en mode sombre");
              AppState().themeChoisi = ThemeMode.dark;
              AppState().update(() {});
            },
            icon: Icon(Icons.dark_mode),
          ),
        ],
      ),
      body: Center(child: _buildBody(context)),
    );
  }

  Widget _buildBody(BuildContext context) {
    //! 1. chargement en cours, on affiche le chargeur
    if (_uvm.isLoading) {
      return CircularProgressIndicator();
    }

    //! 2. Si erreur
    if (_uvm.erreur != null) {
      return Text(
        "Une erreur est survenue: ${_uvm.erreur!}",
        style: TextStyle(color: Theme.of(context).colorScheme.error),
      );
    }

    //! 3. Si liste vide
    if (_uvm.utilisateurs.isEmpty) {
      return Text("Aucun utilisateur trouve");
    }

    //! 4. Pas besoin d'un if car a ce niveau obligatoirement
    //! la variable utilisateurs est remplie donc on retourne la listView
    return ListView.separated(
      itemBuilder: (context, index){
        //! recuperation de l'utilisateur en cours
        final utilisateur = _uvm.utilisateurs[index];
        return ListTile(
          title: Text("${utilisateur.nomComplet}"),
          subtitle: Text("${utilisateur.adresseEmail}"),
          leading: CircleAvatar(
            radius: 40,
            backgroundImage: NetworkImage("https//i.pravatar.cc/160?img=${utilisateur.identifiant}"),
          ),
        );
        
      },
      separatorBuilder: (context, index) => Divider(height: 3,),
      itemCount: _uvm.utilisateurs.length,
    );
  }
}
