import 'package:flutter/material.dart';

class AppState extends ChangeNotifier {
  static final AppState _singleton = AppState._internal();

  //! constructeur private
  AppState._internal();

  //! retourn l'instance
  factory AppState() => _singleton;

  ThemeMode? themeChoisi;

  bool estConnect = false;

  //! notifier tous les widgets abonne a notre instance
  void update(VoidCallback Callback) {
    Callback();
    notifyListeners(); //! permet de rebuilder toutes les pages abonnees
  }
}
