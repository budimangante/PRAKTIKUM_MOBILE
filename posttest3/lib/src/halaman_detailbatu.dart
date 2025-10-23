import 'package:flutter/material.dart';

class DetailBatuPage extends StatelessWidget {
  final String namaBatu;
  final String gambar;

  const DetailBatuPage({super.key, required this.namaBatu, required this.gambar});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[50],
      appBar: AppBar(
        title: Text(namaBatu),
        backgroundColor: Colors.blueGrey[700],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Hero(
              tag: namaBatu,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(gambar, height: 200, fit: BoxFit.cover),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              namaBatu,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              "Batu ini dikenal memiliki keindahan alami yang luar biasa. "
              "Dalam ensiklopedia lengkap, dijelaskan asal-usul, warna, "
              "dan manfaat yang dipercaya oleh masyarakat.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
