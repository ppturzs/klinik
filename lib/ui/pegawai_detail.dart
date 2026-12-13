import 'package:flutter/material.dart';
import '../model/pegawai.dart';
import 'pegawai_update_form.dart';

class PegawaiDetail extends StatelessWidget {
  final Pegawai pegawai;
  const PegawaiDetail({Key? key, required this.pegawai}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail Pegawai")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("NIP: ${pegawai.nip}", style: const TextStyle(fontSize: 18)),
            Text("Nama: ${pegawai.nama}", style: const TextStyle(fontSize: 18)),
            Text("Tanggal Lahir: ${pegawai.tanggalLahir}", style: const TextStyle(fontSize: 18)),
            Text("Nomor Telepon: ${pegawai.nomorTelepon}", style: const TextStyle(fontSize: 18)),
            Text("Email: ${pegawai.email}", style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 30),
            Row(
              children: [
                ElevatedButton(
                  onPressed: () async {
                    final updated = await Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => PegawaiUpdateForm(pegawai: pegawai)),
                    );
                    if (updated != null) Navigator.pop(context, "updated");
                  },
                  child: const Text("Ubah"),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text("Hapus Data"),
                        content: const Text("Yakin ingin menghapus data ini?"),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                              Navigator.pop(context, "deleted");
                            },
                            child: const Text("Ya"),
                          ),
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text("Tidak"),
                          ),
                        ],
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  child: const Text("Hapus"),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
