import 'package:flutter/material.dart';
import '../model/pasien.dart';
import '../service/pasien_service.dart';
import 'pasien_detail.dart';

class PasienUpdateForm extends StatefulWidget {
  final Pasien pasien;
  const PasienUpdateForm({Key? key, required this.pasien}) : super(key: key);

  @override
  _PasienUpdateFormState createState() => _PasienUpdateFormState();
}

class _PasienUpdateFormState extends State<PasienUpdateForm> {
  final _nomorRmCtrl = TextEditingController();
  final _namaCtrl = TextEditingController();
  final _tglLahirCtrl = TextEditingController();
  final _noTelpCtrl = TextEditingController();
  final _alamatCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _nomorRmCtrl.text = widget.pasien.nomorRm;
    _namaCtrl.text = widget.pasien.nama;
    _tglLahirCtrl.text = widget.pasien.tanggalLahir.toIso8601String().split('T')[0]; // ✅ aman & ISO format
    _noTelpCtrl.text = widget.pasien.nomorTelepon.toString();
    _alamatCtrl.text = widget.pasien.alamat;
  }

  @override
  void dispose() {
    _nomorRmCtrl.dispose();
    _namaCtrl.dispose();
    _tglLahirCtrl.dispose();
    _noTelpCtrl.dispose();
    _alamatCtrl.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: widget.pasien.tanggalLahir,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        _tglLahirCtrl.text = picked.toIso8601String().split('T')[0];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ubah Pasien")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ListView(
          children: [
            TextField(
              controller: _nomorRmCtrl,
              decoration: const InputDecoration(labelText: "Nomor RM"),
            ),
            TextField(
              controller: _namaCtrl,
              decoration: const InputDecoration(labelText: "Nama"),
            ),
            TextField(
              controller: _tglLahirCtrl,
              readOnly: true,
              decoration: const InputDecoration(
                labelText: "Tanggal Lahir",
                suffixIcon: Icon(Icons.calendar_today),
              ),
              onTap: _selectDate,
            ),
            TextField(
              controller: _noTelpCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Nomor Telepon"),
            ),
            TextField(
              controller: _alamatCtrl,
              decoration: const InputDecoration(labelText: "Alamat"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                // ✅ Validasi sederhana
                if (_nomorRmCtrl.text.isEmpty ||
                    _namaCtrl.text.isEmpty ||
                    _tglLahirCtrl.text.isEmpty ||
                    _noTelpCtrl.text.isEmpty ||
                    _alamatCtrl.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Mohon lengkapi semua data')),
                  );
                  return;
                }

                try {
                  // ✅ Konversi tipe data
                  DateTime tglLahir = DateTime.parse(_tglLahirCtrl.text);
                  int noTelp = int.tryParse(_noTelpCtrl.text) ?? 0;

                  // ✅ Buat objek pasien baru
                  Pasien pasien = Pasien(
                    id: widget.pasien.id,
                    nomorRm: _nomorRmCtrl.text,
                    nama: _namaCtrl.text,
                    tanggalLahir: tglLahir,
                    nomorTelepon: noTelp,
                    alamat: _alamatCtrl.text,
                  );

                  // ✅ Simpan perubahan ke server
                  await PasienService().ubah(pasien, widget.pasien.id!);

                  // ✅ Pindah ke halaman detail
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => PasienDetail(pasien: pasien)),
                  );

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Data pasien berhasil diperbarui')),
                  );
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Gagal menyimpan: $e')),
                  );
                }
              },
              child: const Text("Simpan Perubahan"),
            ),
          ],
        ),
      ),
    );
  }
}
