import 'package:flutter/material.dart';

class TabFormal extends StatelessWidget {
  const TabFormal({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2, // Jumlah kolom
      padding: const EdgeInsets.all(10),
      children: List.generate(6, (index) {
        return Card(
          elevation: 4,
          margin: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                // Menggunakan Image.network untuk memuat gambar dari URL
                child: Image.network(
                  'https://picsum.photos/200/300?random=${index + 100}', // Menambah random seed agar gambar berbeda
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'Formal ${index + 1}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
