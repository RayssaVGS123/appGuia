import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:turismo/controllers/favoritos_controller.dart';
import 'package:turismo/controllers/lugares_controller.dart';
import 'package:turismo/controllers/theme_controller.dart';
import 'package:turismo/controllers/camera_controller.dart';
import 'package:turismo/controllers/auth_controller.dart';
import 'package:turismo/screens/tela_camera.dart';
import 'package:turismo/screens/home_screen.dart';
import 'package:turismo/screens/login.dart';
import 'package:turismo/screens/lugares_screen.dart';
import 'package:turismo/themes/app_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<ThemeController>(
          create: (_) => ThemeController(),
        ),
        ChangeNotifierProvider<FavoritosController>(
          create: (_) => FavoritosController(),
        ),
        ChangeNotifierProvider<CameraController>(
          create: (_) => CameraController(),
        ),
        ChangeNotifierProvider<LugaresController>(
          create: (_) => LugaresController(),
        ),
        ChangeNotifierProvider<AuthController>(
          create: (_) => AuthController(),
        ),
      ],

      child: Consumer<ThemeController>(
        builder: (context, themeController, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme(),
            darkTheme: AppTheme.darkTheme(),
            themeMode: themeController.temaAtual,

            initialRoute: '/',

            routes: {
              '/': (context) => Login(),
              '/home': (context) => HomeScreen(),
              'lugares': (context) => const LugaresScreen(),
              '/camera': (context) => const TelaCamera(),
            },
          );
        },
      ),
    );
  }
}
