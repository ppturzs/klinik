import 'package:flutter/material.dart';
import '../model/pegawai.dart';

class PegawaiUpdateForm extends StatefulWidget {
  final Pegawai pegawai;
  const PegawaiUpdateForm({Key? key, required this.pegawai}) : super(key: key);

  @override
  _PegawaiUpdateFormState createState() => _PegawaiUpdateFormState();
}

class _PegawaiUpdateFormState extends State<PegawaiUpdateForm> {
  final _nipCtrl = TextEditingController();
  final _namaCtrl = TextEditingController();
  final _tglLahirCtrl = TextEditingController();
  final _noTelpCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _nipCtrl.text = widget.pegawai.nip;
    _namaCtrl.text = widget.pegawai.nama;
    _tglLahirCtrl.text = widget.pegawai.tanggalLahir;
    _noTelpCtrl.text = widget.pegawai.nomorTelepon;
    _emailCtrl.text = widget.pegawai.email;
    _passwordCtrl.text = widget.pegawai.password;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ubah Pegawai")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: _nipCtrl, decoration: const InputDecoration(labelText: "NIP")),
              TextField(controller: _namaCtrl, decoration: const InputDecoration(labelText: "Nama")),
              TextField(controller: _tglLahirCtrl, decoration: const InputDecoration(labelText: "Tanggal Lahir")),
              TextField(controller: _noTelpCtrl, decoration: const InputDecoration(labelText: "Nomor Telepon")),
              TextField(controller: _emailCtrl, decoration: const InputDecoration(labelText: "Email")),
              TextField(controller: _passwordCtrl, decoration: const InputDecoration(labelText: "Password")),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  final updated = Pegawai(
                    id: widget.pegawai.id,
                    nip: _nipCtrl.text,
                    nama: _namaCtrl.text,
                    tanggalLahir: _tglLahirCtrl.text,
                    nomorTelepon: _noTelpCtrl.text,
                    email: _emailCtrl.text,
                    password: _passwordCtrl.text,
                  );
                  Navigator.pop(context, updated);
                },
                child: const Text("Simpan Perubahan"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
