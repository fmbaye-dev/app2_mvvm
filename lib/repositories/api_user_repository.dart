import 'dart:convert';

import 'package:app2_mvvm/dto/user_dto.dart';
import 'package:app2_mvvm/models/user_model.dart';
import 'package:app2_mvvm/repositories/user_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class ApiUserRepository implements UserRepository {
  static const String _baseUrl = 'https://jsonplaceholder/typicode.com';

  @override
  Future<UserModel> deleteUser(int identifiant) {
    // TODO: implement deleteUser
    throw UnimplementedError();
  }

  @override
  Future<List<UserModel>> fetchAllUsers() async {
    List<UserModel> users = [];
    try {
      final response = await http.get(Uri.parse("$_baseUrl/users"));
      if (response.statusCode == 200) {
        if (kDebugMode) {
          print(response.body);
        }
        //! traitement avec UserDto, UserModel

        //! 1. recuperation des resultats en Map<String, dynamic>
        final resultats = jsonDecode(response.body);

        //! 2. Conversion en List<Map<String, dynamic>>
        List<Map<String, dynamic>> contenu = List<Map<String, dynamic>>.from(
          resultats,
        );

        //! 3. Conversion en List<UserModel>
        users = contenu.map((utilisateurEnCours) {
          //! 3.1. conversion de l'utilisateur en cours en DTO
          UserDto dto = UserDto.fromJson(utilisateurEnCours);

          //!3.2. conversion du DTO en model
          UserModel user = UserModel(
            identifiant: dto.id,
            nomComplet: dto.name,
            adresseEmail: dto.email,
            nomUtilisateur: dto.username,
          );

          //! 3.3. On retourne le user model dans la list
          return user;
        }).toList();

        return users;
      } else {
        throw Exception('Erreur de chargement des utilisateurs');
      }
    } catch (e) {
      print("Erreur de chargement");
      rethrow;
    }
  }

  @override
  Future<UserModel> fetchUser(int identifiant) {
    // TODO: implement fetchUser
    throw UnimplementedError();
  }

  @override
  Future<UserModel> updateUser(UserModel user) {
    // TODO: implement updateUser
    throw UnimplementedError();
  }
}
