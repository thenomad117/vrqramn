import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:upgrader/upgrader.dart';
import 'package:vqramn/pages/carousel_pages.dart';
import 'acerca_de.dart';
import 'controller/dependecy_injection.dart';
import 'home_screen.dart';
import 'dart:async';
import 'package:flutter_displaymode/flutter_displaymode.dart';

Future<void> main() async {
  DependencyInjection.init();
  WidgetsFlutterBinding.ensureInitialized();
  WidgetsFlutterBinding.ensureInitialized();
  await Upgrader.clearSavedSettings();
  await FlutterDisplayMode.setHighRefreshRate();
  await FlutterDisplayMode.setLowRefreshRate();

  List<DisplayMode> modes = await FlutterDisplayMode.supported;
  try {
    modes = await FlutterDisplayMode.supported;
    modes.forEach(print);
  } on PlatformException {}
  await FlutterDisplayMode.setPreferredMode(modes[0]);
  runApp(const MyApp(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
      routes: {
        'acerca_de': (_) => const AcercaDe(),
        "carousel": (context) => const Carousel(),
      },
    );
  }
}
