// lib/ui/sidebar.dart
import 'package:flutter/material.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const UserAccountsDrawerHeader(
            accountName: Text("Admin"),
            accountEmail: Text("admin@admin.com"),
          ),

          ListTile(
            leading: const Icon(Icons.home),
            title: const Text("Beranda"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/beranda');
            },
          ),

          ListTile(
            leading: const Icon(Icons.local_hospital),
            title: const Text("Poli"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/poli');
            },
          ),

          ListTile(
            leading: const Icon(Icons.people),
            title: const Text("Pegawai"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/pegawai');
            },
          ),

          ListTile(
            leading: const Icon(Icons.account_box_sharp),
            title: const Text("Pasien"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/pasien');
            },
          ),

          ListTile(
            leading: const Icon(Icons.receipt_long),
            title: const Text("Transaksi"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/transaksi');
            },
          ),

          const Spacer(),

          ListTile(
            leading: const Icon(Icons.logout_rounded),
            title: const Text("Keluar"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),
    );
  }
}
