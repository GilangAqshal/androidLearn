import 'package:flutter/material.dart';

import '../helpers/user_info.dart';
import '../ui/beranda.dart';
import '../ui/login.dart';
import '../ui/poli_page.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  /// Membuka halaman menu tanpa menumpuk halaman sebelumnya.
  void _bukaHalaman(BuildContext context, Widget halaman) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute<void>(builder: (context) => halaman),
      (route) => false,
    );
  }

  /// Halaman Pegawai dan Pasien adalah bagian tugas pada modul.
  void _belumTersedia(BuildContext context, String menu) {
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    Navigator.pop(context); // tutup drawer
    messenger.showSnackBar(
      SnackBar(content: Text('Menu $menu belum tersedia')),
    );
  }

  Future<void> _keluar(BuildContext context) async {
    final NavigatorState navigator = Navigator.of(context);
    await UserInfo().logout();
    navigator.pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (context) => const Login()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const UserAccountsDrawerHeader(
            accountName: Text('Admin'),
            accountEmail: Text('admin@admin.com'),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Beranda'),
            onTap: () => _bukaHalaman(context, const Beranda()),
          ),
          ListTile(
            leading: const Icon(Icons.accessible),
            title: const Text('Poli'),
            onTap: () => _bukaHalaman(context, const PoliPage()),
          ),
          ListTile(
            leading: const Icon(Icons.people),
            title: const Text('Pegawai'),
            onTap: () => _belumTersedia(context, 'Pegawai'),
          ),
          ListTile(
            leading: const Icon(Icons.account_box_sharp),
            title: const Text('Pasien'),
            onTap: () => _belumTersedia(context, 'Pasien'),
          ),
          ListTile(
            leading: const Icon(Icons.logout_rounded),
            title: const Text('Keluar'),
            onTap: () => _keluar(context),
          ),
        ],
      ),
    );
  }
}
