import 'package:flutter/material.dart';
import '../model/pegawai.dart';

class PegawaiForm extends StatefulWidget {
  const PegawaiForm({Key? key}) : super(key: key);

  @override
  _PegawaiFormState createState() => _PegawaiFormState();
}

class _PegawaiFormState extends State<PegawaiForm> {
  final _nipCtrl = TextEditingController();
  final _namaCtrl = TextEditingController();
  final _tglLahirCtrl = TextEditingController();
  final _noTelpCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Pegawai")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: _nipCtrl, decoration: const InputDecoration(labelText: "NIP")),
              TextField(controller: _namaCtrl, decoration: const InputDecoration(labelText: "Nama")),
              TextField(controller: _tglLahirCtrl, decoration: const InputDecoration(labelText: "Tanggal Lahir (YYYY-MM-DD)")),
              TextField(controller: _noTelpCtrl, decoration: const InputDecoration(labelText: "Nomor Telepon")),
              TextField(controller: _emailCtrl, decoration: const InputDecoration(labelText: "Email")),
              TextField(controller: _passwordCtrl, decoration: const InputDecoration(labelText: "Password"), obscureText: true),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  final newPegawai = Pegawai(
                    nip: _nipCtrl.text,
                    nama: _namaCtrl.text,
                    tanggalLahir: _tglLahirCtrl.text,
                    nomorTelepon: _noTelpCtrl.text,
                    email: _emailCtrl.text,
                    password: _passwordCtrl.text,
                  );
                  Navigator.pop(context, newPegawai);
                },
                child: const Text("Simpan"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
