import 'package:flutter/material.dart';
import 'halaman_detailbatu.dart';

class JenisBatuPage extends StatelessWidget {
  const JenisBatuPage({super.key});

  final List<Map<String, String>> listBatu = const [
    {'nama': 'Batu Akik', 'gambar': 'assets/batu1.png'},
    {'nama': 'Batu Permata', 'gambar': 'assets/batu2.png'},
    {'nama': 'Batu Giok', 'gambar': 'assets/batu3.png'},
    {'nama': 'Batu Bacan', 'gambar': 'assets/batu4.png'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[50],
      appBar: AppBar(
        backgroundColor: Colors.blueGrey[700],
        title: const Text('Jenis Batu'),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: listBatu.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: CircleAvatar(
                backgroundImage: AssetImage(listBatu[index]['gambar']!),
                radius: 30,
              ),
              title: Text(listBatu[index]['nama']!,
                  style: const TextStyle(fontWeight: FontWeight.w600)),
              trailing: const Icon(Icons.arrow_forward_ios, size: 18),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailBatuPage(
                      namaBatu: listBatu[index]['nama']!,
                      gambar: listBatu[index]['gambar']!,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
