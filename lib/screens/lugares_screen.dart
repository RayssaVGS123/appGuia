import 'package:flutter/material.dart';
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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Guia de Copacabana"),
        actions: [
          Consumer<ThemeController>(
            builder: (context, ThemeController, child) {
            return IconButton(
            onPressed: () => ThemeController.alterarTema(),
            icon: Icon(ThemeController.iconeAtual),
          );
          }),
        ],
      ),
      body: Consumer<LugaresController>(
        builder: (context, lugarController, child) {
          //se estiver carregando
          if(lugarController.carregando) {
            return Center(child: CircularProgressIndicator());
          }

          //se tiver erro
          if(lugarController.erro != '') {
            return Center(child: Text(lugarController.erro!));
          }

          //se a lista retornar vazia
          if(lugarController.lugares.isEmpty) {
            return Center(child: Text("Não há lugares para exibir!"));
          }

          return ListView.builder(
            itemCount: lugarController.lugares.length,
            itemBuilder: (context, index) {
              final lugar = lugarController.lugares[index];
              return Card(
                child: ListTile(
                  title: Text(lugar.nome), //titulo
                  subtitle: Text(lugar.descricao), //subtitulo abaixo do titulo
                  leading: CircleAvatar(child: Icon(Icons.place)), // item que fica a esquerda do titulo
                  trailing: Consumer<FavoritosController>(
                    builder: (context, favoritos, child) => IconButton(
                      
                      icon: Icon(
                        favoritos.isFavorito(lugar.id)
                        ? Icons.favorite
                        : Icons.favorite_border,
                        color: favoritos.isFavorito(lugar.id)
                        ? Colors.red
                        : Colors.grey,
                      ),
                      onPressed: () => favoritos.favoritar( lugar.id),
                      ),
                     ),
                     
                ),
              );
            },
          );
        },
      ),
    );
  }
}