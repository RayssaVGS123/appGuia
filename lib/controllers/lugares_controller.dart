import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:turismo/models/lugar_model.dart';
import 'package:turismo/services/lugares_service.dart';

class LugaresController extends ChangeNotifier {
  bool carregando = false;
  String? erro = "";
  Position? posicaoAtual;
  List<LugarModel> _lugares = [];
  List<LugarModel> get lugares => _lugares;

  LugaresController() {
    listarLugares();
  }

  Future<void> listarLugares() async {
    carregando = true;
    erro = "";
    notifyListeners();


    try {
      final lugaresService = LugaresService();
      final listaLugares = await lugaresService.buscarLugares();

      _lugares = listaLugares;
    } catch(e) {
      erro = 'Erro ao buscar lugares; ${e.toString()}';
    } finally {
      carregando = false;
      notifyListeners();
    }
  }

  Future<void> obterLocalizacao() async {
    carregando = true;
    erro = "";
    notifyListeners();

    try {
      final serviceAtivo = await Geolocator.isLocationServiceEnabled();
      if (!serviceAtivo) {
        throw Exception("Ative o GPS/localização no dispositivo.");
      }

      var permissao = await Geolocator.checkPermission();
      if (permissao == LocationPermission.denied) {
        permissao = await Geolocator.requestPermission();
      }

      if (permissao == LocationPermission.denied) {
        throw Exception("Permissão de localização negada.");
      }
      if (permissao == LocationPermission.deniedForever) {
        throw Exception("Permissão negada permanentemente. Habilite-a nas configurações do aplicativo.");
      }

      posicaoAtual = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      _lugares.sort((a, b) {
        final distanciaA = Geolocator.distanceBetween(
          posicaoAtual!.latitude,
          posicaoAtual!.longitude,
          a.latitude,
          a.longitude,
        );
        final distanciaB = Geolocator.distanceBetween(
          posicaoAtual!.latitude,
          posicaoAtual!.longitude,
          b.latitude,
          b.longitude,
        );
        return distanciaA.compareTo(distanciaB);
      });
    } catch (e) {
      erro = e.toString().replaceFirst("Exception: ", "");
    } finally {
      carregando = false;
      notifyListeners();
    }
  }

  double? distanciaDoLugar(LugarModel lugar) {
    if (posicaoAtual == null) return null;

    return Geolocator.distanceBetween(
      posicaoAtual!.latitude,
      posicaoAtual!.longitude,
      lugar.latitude,
      lugar.longitude,
    );
  }
}