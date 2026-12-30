// Titik masuk aplikasi: GetMaterialApp, tema, dan registrasi FilmController.

import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

import 'controllers/film_controller.dart';
import 'pages/home_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Mengatur SQLite khusus saat aplikasi dijalankan di Chrome.
  if (kIsWeb) {
    databaseFactory = databaseFactoryFfiWeb;
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const warnaUtama = Color(0xFF3A66B7);

    return GetMaterialApp(
      title: 'MyMovieList',
      debugShowCheckedModeBanner: false,

      initialBinding: BindingsBuilder(() {
        Get.put(FilmController());
      }),

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: warnaUtama,
          brightness: Brightness.light,
        ),

        scaffoldBackgroundColor: const Color(0xFFEAF0FA),

        useMaterial3: true,

        appBarTheme: const AppBarTheme(
          backgroundColor: warnaUtama,
          foregroundColor: Colors.white,
          elevation: 0,
        ),

        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: warnaUtama,
          foregroundColor: Colors.white,
        ),

        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: warnaUtama,
            foregroundColor: Colors.white,
          ),
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: warnaUtama,
            foregroundColor: Colors.white,
          ),
        ),

        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: Colors.white,
          indicatorColor: warnaUtama.withValues(alpha: 0.15),

          iconTheme: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const IconThemeData(color: warnaUtama);
            }

            return const IconThemeData(color: Color(0xFF64748B));
          }),

          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const TextStyle(
                color: warnaUtama,
                fontWeight: FontWeight.bold,
              );
            }

            return const TextStyle(color: Color(0xFF64748B));
          }),
        ),
      ),

      home: HomePage(),
    );
  }
}
