import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';
import 'package:turismo/controllers/favoritos_controller.dart';
import 'package:turismo/controllers/lugares_controller.dart';
import 'package:turismo/controllers/theme_controller.dart';

class LugaresScreen extends StatefulWidget {
  const LugaresScreen({super.key});

  @override
  State<LugaresScreen> createState() => _LugaresScreenState();
}

class _LugaresScreenState extends State<LugaresScreen> {
  final MapController _mapController = MapController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<LugaresController>().obterLocalizacao();
    });
  }

  void _centralizarMapa(LugaresController controller) {
    if (controller.posicaoAtual == null) return;

    _mapController.move(
      LatLng(
        controller.posicaoAtual!.latitude,
        controller.posicaoAtual!.longitude,
      ),
      15,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Guia de Copacabana"),
        actions: [
          IconButton(
            tooltip: "Usar minha localização",
            icon: const Icon(Icons.my_location),
            onPressed: () async {
              final controller = context.read<LugaresController>();
              await controller.obterLocalizacao();
              if (mounted) _centralizarMapa(controller);
            },
          ),
          Consumer<ThemeController>(
            builder: (context, themeController, child) {
              return IconButton(
                onPressed: themeController.alterarTema,
                icon: Icon(themeController.iconeAtual),
              );
            },
          ),
        ],
      ),
      body: Consumer<LugaresController>(
        builder: (context, lugarController, child) {
          final centro = lugarController.posicaoAtual == null
              ? const LatLng(-22.9711, -43.1822)
              : LatLng(
                  lugarController.posicaoAtual!.latitude,
                  lugarController.posicaoAtual!.longitude,
                );

          final marcadores = lugarController.lugares
              .map(
                (lugar) => Marker(
                  point: LatLng(lugar.latitude, lugar.longitude),
                  width: 42,
                  height: 42,
                  child: Tooltip(
                    message: lugar.nome,
                    child: const Icon(
                      Icons.location_pin,
                      color: Colors.red,
                      size: 42,
                    ),
                  ),
                ),
              )
              .toList();

          if (lugarController.posicaoAtual != null) {
            marcadores.add(
              Marker(
                point: centro,
                width: 42,
                height: 42,
                child: const Icon(
                  Icons.my_location,
                  color: Colors.blue,
                  size: 38,
                ),
              ),
            );
          }

          if (lugarController.lugares.isEmpty && lugarController.carregando) {
            return const Center(child: CircularProgressIndicator());
          }

          return Column(
            children: [
              SizedBox(
                height: 240,
                child: FlutterMap(
                  mapController: _mapController,
                  options: MapOptions(
                    initialCenter: centro,
                    initialZoom: 14,
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'com.example.turismo',
                    ),
                    MarkerLayer(markers: marcadores),
                  ],
                ),
              ),
              if (lugarController.erro != null && lugarController.erro!.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(lugarController.erro!),
                ),
              Expanded(
                child: lugarController.lugares.isEmpty
                    ? const Center(child: Text("Não há lugares para exibir!"))
                    : ListView.builder(
                        itemCount: lugarController.lugares.length,
                        itemBuilder: (context, index) {
                          final lugar = lugarController.lugares[index];
                          final distancia =
                              lugarController.distanciaDoLugar(lugar);
                          final textoDistancia = distancia == null
                              ? lugar.descricao
                              : "${distancia < 1000 ? '${distancia.round()} m' : '${(distancia / 1000).toStringAsFixed(1)} km'} • ${lugar.descricao}";

                          return Card(
                            child: ListTile(
                              title: Text(lugar.nome),
                              subtitle: Text(textoDistancia),
                              leading:
                                  const CircleAvatar(child: Icon(Icons.place)),
                              trailing: Consumer<FavoritosController>(
                                builder: (context, favoritos, child) =>
                                    IconButton(
                                  icon: Icon(
                                    favoritos.isFavorito(lugar.id)
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: favoritos.isFavorito(lugar.id)
                                        ? Colors.red
                                        : Colors.grey,
                                  ),
                                  onPressed: () =>
                                      favoritos.favoritar(lugar.id),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}