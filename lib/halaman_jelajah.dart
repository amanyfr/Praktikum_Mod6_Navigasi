import 'package:flutter/material.dart';
import 'tab_formal.dart';
import 'tab_kasual.dart';
import 'tab_vintage.dart';

class HalamanJelajah extends StatefulWidget {
  const HalamanJelajah({super.key});

  @override
  State<HalamanJelajah> createState() => _HalamanJelajahState();
}

class _HalamanJelajahState extends State<HalamanJelajah> {
  // Variabel untuk menyimpan indeks tab yang sedang aktif
  int _selectedIndex = 0;

  // List widget untuk setiap tab yang akan ditampilkan oleh IndexedStack
  static const List<Widget> _widgetOptions = <Widget>[
    TabFormal(),
    TabKasual(),
    TabVintage(),
  ];

  // Fungsi yang dipanggil ketika item BottomNavigationBar di tap
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman Jelajah'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      // IndexedStack digunakan untuk mempertahankan state (scroll position dll)
      // dari setiap tab meskipun kita berpindah antar tab
      body: IndexedStack(
        index: _selectedIndex,
        children: _widgetOptions,
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.business_center),
            label: 'Formal',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.style),
            label: 'Kasual',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.camera_alt),
            label: 'Vintage',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue,
        onTap: _onItemTapped,
      ),
    );
  }
}
