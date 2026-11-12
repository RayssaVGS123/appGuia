
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:turismo/controllers/theme_controller.dart';
import 'package:turismo/screens/tela_camera.dart';
// import 'package:turismo/screens/lugares_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  // final VoidCallback alternarTema;
  // const HomeScreen({super.key, required this.alternarTema});
  // const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Guia de Copacabana"),
        actions: [
          // NOVO: botão para abrir a câmera
          IconButton(
            icon: Icon(Icons.camera_alt),
            tooltip: 'Abrir câmera',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TelaCamera(),
                ),
              );
            },
          ),

          Consumer<ThemeController>(
            builder: (context, ThemeController, child) {
              return IconButton(
                onPressed: () => ThemeController.alterarTema(),
                icon: Icon(ThemeController.iconeAtual),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  height: 300,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage("image/Home.jpg"),
                      fit: BoxFit.cover,
                    ),
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),

                SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: Text(
                    "Bem-vindo ao Guia de Copacabana",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                ),

                SizedBox(height: 8),

                SizedBox(
                  width: double.infinity,
                  child: Text(
                    "Conheça os melhores lugares para visitar, comer e aproveitar Copacabana.",
                    style: TextStyle(fontSize: 16),
                  ),
                ),

                SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: Text(
                    "Explore Copacabana",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),

                SizedBox(height: 15),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        Icon(Icons.beach_access, size: 40),
                        SizedBox(height: 5),
                        Text("Praias"),
                      ],
                    ),

                    Column(
                      children: [
                        Icon(Icons.location_on, size: 40),
                        SizedBox(height: 5),
                        Text("Lugares"),
                      ],
                    ),

                    Column(
                      children: [
                        Icon(Icons.restaurant, size: 40),
                        SizedBox(height: 5),
                        Text("Comidas"),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: 25),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      debugPrint("Botão clicado");
                    },
                    child: Text("Conheça Copacabana"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.place),
        onPressed: () => Navigator.pushNamed(context, 'lugares'),
      ),
    );
  }
}
