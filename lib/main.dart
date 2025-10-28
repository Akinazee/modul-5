import 'package:flutter/material.dart';

void main() {
  // Disarankan menggunakan const jika widget tidak berubah
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Music Card Demo',
      // a. Gunakan ThemeData.dark()
      theme: ThemeData.dark(),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        // b. AppBar dengan judul "Sedang memutar" dan centerTitle: true
        appBar: AppBar(
          title: const Text('Sedang memutar'),
          centerTitle: true,
        ),
        // c. Tempatkan widget Card di bagian tengah layar
        body: Center(
          // Tambahkan Padding agar Card tidak menempel ke tepi layar
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Card(
              // d. Atur properti Card: elevation
              elevation: 4,
              // d. Atur properti Card: shape
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                // d. (dari 5.5.c) padding: EdgeInsets.all(12) di dalam Card
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  children: [
                    // Ikon cover album
                    const Icon(
                      Icons.album,
                      size: 50,
                      // Beri warna agar terlihat kontras di mode gelap
                      color: Colors.cyanAccent,
                    ),

                    // Gunakan SizedBox untuk jarak tetap (sesuai modul)
                    const SizedBox(width: 12),

                    // Kolom untuk Judul dan Artis
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      // mainAxisSize: MainAxisSize.min agar kolom tidak makan tempat
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Di sini ada judul lagu',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        // SizedBox untuk jarak tetap antar teks
                        SizedBox(height: 4),
                        Text(
                          'Di sini ada nama artis',
                          style: TextStyle(
                            color: Colors.white70, // Warna lebih redup
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),

                    // Gunakan Spacer untuk mendorong ikon 'like' ke kanan
                    const Spacer(),

                    // Tombol aksi (like)
                    const Icon(
                      Icons.favorite,
                      color: Colors.red,
                      size: 30,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}