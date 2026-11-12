import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:turismo/models/lugar_model.dart';

class LugaresService {
  String endpoint = 'https://guiaturismo.onrender.com/lugares';
  String endpointFavoritos = 'https://guiaturismo.onrender.com/favoritos';
  int pagina = 1;
  int limite = 10;

  Future<List<LugarModel>> buscarLugares() async {
    try{
      final response = await http.get(Uri.parse('$endpoint?pagina=$pagina&limite=$limite')
      );
      if(response.statusCode == 200) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        final List<dynamic> data = responseData['data'];
        return data.map((item) => LugarModel.fromJson(item)).toList(); 
      } else {
        throw Exception('Erro na requisição. Código: ${response.body}');
      }
    } catch (e) {
      rethrow;
    }
  }
  Future<List<LugarModel>> listarFavoritos(String token) async{
    try{
      final response = await http.get(
        Uri.parse(endpointFavoritos),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',//token autorização
        },
      );
      if (response.statusCode == 200) {
        Map<String, dynamic> dados = json.decode(response.body);
        final List<dynamic> data = dados['data'];
        return data.map((item) => LugarModel.fromJson(item)).toList();
      } else {
        throw Exception('Erro Código: ${response.body}');
      }
    }catch (e) {
      rethrow;
    }
  }
}