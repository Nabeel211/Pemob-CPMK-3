import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Saya'),
        backgroundColor: Colors.pinkAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Foto Profil
            Center(
              child: CircleAvatar(
                radius: 50,
                backgroundImage: const AssetImage('assets/images/profile.jpg'),
                backgroundColor: Colors.grey[200],
              ),
            ),
            const SizedBox(height: 16),

            // Nama dan Email Pengguna
            const Text(
              'Daan Nabil',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              'daannabil@example.com',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 24),

            // Menu List
            ListTile(
              leading: const Icon(Icons.shopping_bag, color: Colors.pinkAccent),
              title: const Text('Pesanan Saya'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Get.snackbar('Info', 'Menu Pesanan Saya diklik');
              },
            ),
            const Divider(),

            ListTile(
              leading: const Icon(Icons.location_on, color: Colors.pinkAccent),
              title: const Text('Alamat Saya'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Get.snackbar('Info', 'Menu Alamat Saya diklik');
              },
            ),
            const Divider(),

            ListTile(
              leading: const Icon(Icons.settings, color: Colors.pinkAccent),
              title: const Text('Pengaturan Akun'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Get.snackbar('Info', 'Menu Pengaturan Akun diklik');
              },
            ),
            const Divider(),

            // Tombol Logout
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Get.snackbar(
                    'Logout',
                    'Anda telah keluar dari akun',
                    backgroundColor: Colors.pinkAccent,
                    colorText: Colors.white,
                  );
                },
                icon: const Icon(Icons.logout, color: Colors.white),
                label: const Text(
                  'Logout',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pinkAccent,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
