import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Kita tidak pakai AppBar di sini karena nanti akan ikut AppBar dari TabBar di main.dart
      // atau jika dipush sendiri, Scaffold ini akan menyesuaikan.
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.home, size: 100, color: Colors.blue),
            const Text('Selamat Datang di Home Page', style: TextStyle(fontSize: 20)),
            const SizedBox(height: 20),
            
            // Tombol Navigasi ke Profil
            ElevatedButton.icon(
              onPressed: () {
                // Menggunakan Named Route
                Navigator.pushNamed(context, '/profile');
              },
              icon: const Icon(Icons.person),
              label: const Text('Ke Halaman Profil'),
            ),
            
            const SizedBox(height: 10),
            
            // Tombol Navigasi ke Settings
            ElevatedButton.icon(
              onPressed: () {
                // Menggunakan Named Route
                Navigator.pushNamed(context, '/settings');
              },
              icon: const Icon(Icons.settings),
              label: const Text('Ke Halaman Pengaturan'),
            ),
          ],
        ),
      ),
    );
  }
} 