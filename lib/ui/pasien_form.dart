import 'package:flutter/material.dart';
import '../model/pasien.dart';
import '../service/pasien_service.dart';
import 'pasien_detail.dart';

class PasienForm extends StatefulWidget {
  const PasienForm({Key? key}) : super(key: key);

  @override
  _PasienFormState createState() => _PasienFormState();
}

class _PasienFormState extends State<PasienForm> {
  final _formKey = GlobalKey<FormState>();
  final _nomorRmCtrl = TextEditingController();
  final _namaCtrl = TextEditingController();
  final _tglLahirCtrl = TextEditingController();
  final _noTelpCtrl = TextEditingController();
  final _alamatCtrl = TextEditingController();

  DateTime? _tanggalLahir; // simpan dalam bentuk DateTime

  @override
  void dispose() {
    _nomorRmCtrl.dispose();
    _namaCtrl.dispose();
    _tglLahirCtrl.dispose();
    _noTelpCtrl.dispose();
    _alamatCtrl.dispose();
    super.dispose();
  }

  // Fungsi untuk memilih tanggal lahir
  Future<void> _pilihTanggal(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _tanggalLahir ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        _tanggalLahir = picked;
        _tglLahirCtrl.text =
            "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Pasien")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // Nomor RM
              TextFormField(
                controller: _nomorRmCtrl,
                decoration: const InputDecoration(labelText: "Nomor RM"),
                validator: (value) =>
                    value!.isEmpty ? "Nomor RM wajib diisi" : null,
              ),

              // Nama
              TextFormField(
                controller: _namaCtrl,
                decoration: const InputDecoration(labelText: "Nama"),
                validator: (value) =>
                    value!.isEmpty ? "Nama wajib diisi" : null,
              ),

              // Tanggal Lahir
              TextFormField(
                controller: _tglLahirCtrl,
                readOnly: true,
                decoration: InputDecoration(
                  labelText: "Tanggal Lahir",
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.calendar_today),
                    onPressed: () => _pilihTanggal(context),
                  ),
                ),
                validator: (value) =>
                    value!.isEmpty ? "Tanggal lahir wajib diisi" : null,
              ),

              // Nomor Telepon (int)
              TextFormField(
                controller: _noTelpCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Nomor Telepon"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Nomor telepon wajib diisi";
                  }
                  if (int.tryParse(value) == null) {
                    return "Nomor telepon harus berupa angka";
                  }
                  return null;
                },
              ),

              // Alamat
              TextFormField(
                controller: _alamatCtrl,
                decoration: const InputDecoration(labelText: "Alamat"),
                validator: (value) =>
                    value!.isEmpty ? "Alamat wajib diisi" : null,
              ),

              const SizedBox(height: 20),

              // Tombol Simpan
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    // Pastikan tanggal tidak null
                    if (_tanggalLahir == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content:
                                Text("Silakan pilih tanggal lahir terlebih dahulu")),
                      );
                      return;
                    }

                    Pasien pasien = Pasien(
                      nomorRm: _nomorRmCtrl.text,
                      nama: _namaCtrl.text,
                      tanggalLahir: _tanggalLahir!,
                      nomorTelepon: int.parse(_noTelpCtrl.text),
                      alamat: _alamatCtrl.text,
                    );

                    print("📤 Data dikirim: ${pasien.toJson()}");

                    try {
                      final value = await PasienService().simpan(pasien);
                      print("✅ Response API: ${value.toJson()}");

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text("Pasien berhasil disimpan")),
                      );

                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PasienDetail(pasien: value),
                        ),
                      );
                    } catch (e) {
                      print("❌ Error: $e");
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text("Gagal menyimpan pasien")),
                      );
                    }
                  }
                },
                child: const Text("Simpan"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
