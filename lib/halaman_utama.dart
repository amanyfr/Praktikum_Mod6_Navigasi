import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HalamanUtama extends StatelessWidget {
  const HalamanUtama({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman Utama'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      // endDrawer digunakan agar drawer muncul dari kanan
      endDrawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                color: Colors.blue,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Menampilkan logo menggunakan Image.network
                  Expanded(
                    child: Image.network(
                      'https://upload.wikimedia.org/wikipedia/id/thumb/d/d5/Telkom_University_Logo.png/300px-Telkom_University_Logo.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Menu Navigasi',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.explore),
              title: const Text('Halaman Jelajah'),
              onTap: () {
                // Navigasi menggunakan go_router
                context.push('/jelajah');
                // Catatan: Anda juga bisa menggunakan context.go('/jelajah') 
                // context.go() mengganti route saat ini, sedangkan context.push() menambahkannya ke dalam stack
              },
            ),
          ],
        ),
      ),
      body: const Center(
        child: Text(
          'Selamat Datang di Aplikasi Navigasi!\n\nSilakan buka Drawer dari ikon di pojok kanan atas.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
