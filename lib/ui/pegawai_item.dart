import 'package:flutter/material.dart';
import '../model/pegawai.dart';

class PegawaiItem extends StatelessWidget {
  final Pegawai pegawai;
  final VoidCallback onDetail;

  const PegawaiItem({Key? key, required this.pegawai, required this.onDetail})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
      child: ListTile(
        title: Text(pegawai.nama),
        subtitle: Text("NIP: ${pegawai.nip}"),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: onDetail,
      ),
    );
  }
}
