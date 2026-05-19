import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'halaman_utama.dart';
import 'halaman_jelajah.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Konfigurasi GoRouter
    final GoRouter router = GoRouter(
      initialLocation: '/', // Route awal saat aplikasi dibuka
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const HalamanUtama(),
        ),
        GoRoute(
          path: '/jelajah',
          builder: (context, state) => const HalamanJelajah(),
        ),
      ],
    );

    return MaterialApp.router(
      title: 'Modul 6 Navigasi',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      // Menggunakan routerConfig untuk GoRouter
      routerConfig: router,
    );
  }
}
