// lib/main.dart
import 'package:flutter/material.dart';
import '/helpers/user_info.dart';

// import halaman (pastikan path sebenar di projectmu)
import 'ui/beranda.dart';
import 'ui/login.dart';
import 'ui/poli_page.dart';
import 'ui/pegawai_page.dart';
import 'ui/pasien_page.dart';
import 'ui/transaksi_pasien_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  var token = await UserInfo().getToken();
  final initial = token == null ? '/login' : '/beranda';

  runApp(MaterialApp(
    title: "Klinik APP",
    debugShowCheckedModeBanner: false,
    initialRoute: initial,
    routes: {
      '/login': (context) => const Login(),
      '/beranda': (context) => const Beranda(),
      '/poli': (context) => const PoliPage(),
      '/pegawai': (context) => const PegawaiPage(),
      '/pasien': (context) => const PasienPage(),
      '/transaksi': (context) => const TransaksiPasienPage(),
    },
  ));
}
