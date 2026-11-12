import 'package:flutter/material.dart';
import 'package:turismo/models/lugar_model.dart';
import 'package:turismo/services/favoritos_service.dart';
import 'package:turismo/services/session_service.dart';

class FavoritosController extends ChangeNotifier {
  List<LugarModel> _favoritos = [];
  bool carregando = false;
  String erro = '';

  List<LugarModel> get favoritos => _favoritos;

  Future<void> favoritar(int lugarId) async {
    carregando = true;
    erro = '';
    notifyListeners();

    try {
      final token = await SessionService().pegarToken();

      if (token == null) {
        erro = 'Não autorizado!';
        return;
      }

      await FavoritosService().favoritar(lugarId, token);
    } catch (e) {
      erro = 'Erro ao favoritar!';
      rethrow;
    } finally {
      carregando = false;
      notifyListeners();
    }
  }

  bool isFavorito(int id) {
    return _favoritos.any(
      (favorito) => favorito.id == id,
    );
  }
}