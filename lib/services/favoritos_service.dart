import 'dart:convert';
import 'package:turismo/models/lugar_model.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';

class FavoritosService {
  final String url = 'https://guiaturismo.onrender.com/favoritos';

  Future<void> favoritar(int id, String token) async {
    try {
      final response = await http.post(
        Uri.parse('$url/$id'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token', //token autorização
        },
      );
      if (response.statusCode >= 200 && response.statusCode < 300) {
        debugPrint("FAVORITO $id: Favoritado!");
      } else {
        throw Exception("Erro ao favoritar. ${response.body}");
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void>desfavoritar(int id, String token) async{
    final response = await http.delete(
      Uri.parse('$url/$id'),
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode < 200 || response.statusCode >= 300){
      throw Exception('Erro ao desfavoritar: ${response.statusCode}');
    }
  }
}
