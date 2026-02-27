import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightBlue,
        title: const Text('Tentang Aplikasi', style: TextStyle(color: Colors.white)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 36,
              backgroundColor: Colors.lightBlue,
              child: Icon(Icons.info_outline, size: 40, color: Colors.white),
            ),
            const SizedBox(height: 24),
            const Text(
              'My Notes App',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.lightBlue),
            ),
            const SizedBox(height: 16),
            const Text(
              'Aplikasi ini memungkinkan Anda mencatat berbagai hal dengan cepat dan mudah. '
              'Setiap catatan bisa diberi tanda sebagai "penting" agar lebih mudah ditemukan. '
              'Data disimpan secara lokal menggunakan Hive, sehingga catatan tetap tersimpan '
              'meskipun aplikasi ditutup.',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.justify,
            ),
            const SizedBox(height: 20),
            const Divider(),
            const SizedBox(height: 12),
            Row(
              children: const [
                Icon(Icons.check_circle, color: Colors.green),
                SizedBox(width: 8),
                Expanded(
                  child: Text('Simpan dan edit catatan secara offline.'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: const [
                Icon(Icons.star, color: Colors.orange),
                SizedBox(width: 8),
                Expanded(
                  child: Text('Tandai catatan penting untuk prioritas.'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: const [
                Icon(Icons.storage, color: Colors.blue),
                SizedBox(width: 8),
                Expanded(
                  child: Text('Menggunakan Hive untuk penyimpanan cepat dan ringan.'),
                ),
              ],
            ),
            const SizedBox(height: 40),
            const Text(
              'Dibuat dengan Flutter 💙',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
