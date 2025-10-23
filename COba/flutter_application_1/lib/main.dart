import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contoh SnackBar',
      home: SnackBarExample(),
    );
  }
}

class SnackBarExample extends StatelessWidget {
  const SnackBarExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Contoh SnackBar'),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // Inilah bagian utama untuk menampilkan SnackBar
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Data berhasil disimpan!'),
                duration: Duration(seconds: 2), // lama tampilnya SnackBar
                backgroundColor: Colors.green,  // warna latar belakang
                behavior: SnackBarBehavior.floating, // agar melayang
                action: SnackBarAction(
                  label: 'Undo',
                  textColor: Colors.white,
                  onPressed: () {
                    // aksi tambahan ketika tombol 'Undo' ditekan
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Aksi dibatalkan.'),
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                ),
              ),
            );
          },
          child: Text('Tampilkan SnackBar'),
        ),
      ),
    );
  }
}
