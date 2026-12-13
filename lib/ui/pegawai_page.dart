import 'package:flutter/material.dart';
import '../model/pegawai.dart';
import 'pegawai_detail.dart';
import 'pegawai_form.dart';
import 'pegawai_item.dart';
import '../widget/sidebar.dart';
import '../service/pegawai_service.dart';

class PegawaiPage extends StatefulWidget {
  const PegawaiPage({Key? key}) : super(key: key);

  @override
  _PegawaiPageState createState() => _PegawaiPageState();
}

class _PegawaiPageState extends State<PegawaiPage> {
  final PegawaiService _pegawaiService = PegawaiService();
  List<Pegawai> pegawaiList = [];

  @override
  void initState() {
    super.initState();
    _loadPegawai();
  }

  Future<void> _loadPegawai() async {
    final data = await _pegawaiService.listData();
    setState(() {
      pegawaiList = data;
    });
  }

  void addPegawai(Pegawai pegawai) async {
    pegawai.id = DateTime.now().millisecondsSinceEpoch.toString();
    await _pegawaiService.simpan(pegawai);
    _loadPegawai();
  }

  void updatePegawai(Pegawai pegawai) async {
    int index = pegawaiList.indexWhere((p) => p.id == pegawai.id);
    if (index != -1) {
      await _pegawaiService.ubah(index, pegawai);
      _loadPegawai();
    }
  }

  void deletePegawai(Pegawai pegawai) async {
    int index = pegawaiList.indexWhere((p) => p.id == pegawai.id);
    if (index != -1) {
      await _pegawaiService.hapus(index);
      _loadPegawai();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const Sidebar(),
      appBar: AppBar(
        title: const Text("Data Pegawai"),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () async {
              final newPegawai = await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const PegawaiForm()),
              );
              if (newPegawai != null) addPegawai(newPegawai);
            },
          ),
        ],
      ),
      body: pegawaiList.isEmpty
          ? const Center(child: Text("Belum ada data pegawai"))
          : ListView.builder(
              itemCount: pegawaiList.length,
              itemBuilder: (context, index) {
                return PegawaiItem(
                  pegawai: pegawaiList[index],
                  onDetail: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            PegawaiDetail(pegawai: pegawaiList[index]),
                      ),
                    );
                    if (result == "deleted") deletePegawai(pegawaiList[index]);
                  },
                );
              },
            ),
    );
  }
}
