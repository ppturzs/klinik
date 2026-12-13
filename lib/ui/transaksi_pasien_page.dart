// lib/ui/transaksi_pasien_page.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../service/pasien_service.dart';
import '../service/poli_service.dart';
import '../model/pasien.dart';
import '../model/poli.dart';
import '../widget/sidebar.dart'; // sesuaikan path: ../widget/sidebar.dart atau 'sidebar.dart'

class TransaksiPasienPage extends StatefulWidget {
  const TransaksiPasienPage({Key? key}) : super(key: key);

  @override
  State<TransaksiPasienPage> createState() => _TransaksiPasienPageState();
}

class _TransaksiPasienPageState extends State<TransaksiPasienPage> {
  final PasienService _pasienService = PasienService();
  final PoliService _poliService = PoliService();

  List<Pasien> _pasienList = [];
  String? _selectedPasienId;
  bool _loadingPasien = true;
  String? _errorPasien;

  List<Poli> _poliList = [];
  String? _selectedPoliId;
  bool _loadingPoli = true;
  String? _errorPoli;

  DateTime _selectedDate = DateTime.now();
  final TextEditingController _keluhanController = TextEditingController();
  final Map<String, bool> _obatChecked = {
    'Paracetamol': false,
    'Amoxicillin': false,
    'Vitamin C': false,
  };

  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _loadPasien();
    _loadPoli();
  }

  Future<void> _loadPasien() async {
    setState(() {
      _loadingPasien = true;
      _errorPasien = null;
    });
    try {
      final data = await _pasienService.listData();
      setState(() {
        _pasienList = data;
        _selectedPasienId = data.isNotEmpty ? data.first.id : null;
      });
    } catch (e) {
      setState(() => _errorPasien = 'Gagal memuat pasien: $e');
    } finally {
      setState(() => _loadingPasien = false);
    }
  }

  Future<void> _loadPoli() async {
    setState(() {
      _loadingPoli = true;
      _errorPoli = null;
    });
    try {
      final data = await _poliService.listData();
      setState(() {
        _poliList = data;
        _selectedPoliId = data.isNotEmpty ? data.first.id : null;
      });
    } catch (e) {
      setState(() => _errorPoli = 'Gagal memuat poli: $e');
    } finally {
      setState(() => _loadingPoli = false);
    }
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  String _formatDate(DateTime d) => DateFormat('yyyy-MM-dd').format(d);
  String _formatDateDisplay(DateTime d) => DateFormat('dd-MM-yyyy').format(d);

  Future<void> _submit() async {
    if (_selectedPasienId == null || _selectedPoliId == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Pilih pasien dan poli dulu')));
      return;
    }

    setState(() => _submitting = true);

    final pasien = _pasienList.firstWhere((p) => p.id == _selectedPasienId);
    final poli = _poliList.firstWhere((p) => p.id == _selectedPoliId);
    final selectedObat = _obatChecked.entries.where((e) => e.value).map((e) => e.key).toList();

    final transaksiObj = {
      'poli_id': poli.id,
      'poli_nama': poli.namaPoli,
      'tanggal_berobat': _formatDate(_selectedDate),
      'keluhan': _keluhanController.text.trim(),
      'obat': selectedObat,
      // optional payment fields bisa ditambahkan di sini
    };

    try {
      // append transaksi ke pasien (endpoint 'pasien' lowercase)
      final updated = await _pasienService.tambahTransaksiKePasien(pasien.id!, transaksiObj);
      print('Transaksi berhasil ditambahkan ke pasien ${updated.id}');
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Transaksi berhasil disimpan ke pasien')));
      setState(() {
        _keluhanController.clear();
        _obatChecked.updateAll((k, v) => false);
        _selectedDate = DateTime.now();
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Gagal menyimpan transaksi: $e')));
    } finally {
      setState(() => _submitting = false);
    }
  }

  @override
  void dispose() {
    _keluhanController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tanggalDisplay = _formatDateDisplay(_selectedDate);

    return Scaffold(
      appBar: AppBar(title: const Text('Transaksi Pasien Berobat')),
      drawer: const Sidebar(), // pastikan import path sesuai lokasi file Sidebar
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Form Transaksi', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),

                const Text('Pilih Pasien'),
                const SizedBox(height: 6),
                if (_loadingPasien)
                  const SizedBox(height: 56, child: Center(child: CircularProgressIndicator()))
                else if (_errorPasien != null)
                  Column(children: [
                    Text(_errorPasien!, style: const TextStyle(color: Colors.red)),
                    TextButton.icon(onPressed: _loadPasien, icon: const Icon(Icons.refresh), label: const Text('Coba lagi'))
                  ])
                else
                  DropdownButtonFormField<String>(
                    value: _selectedPasienId,
                    items: _pasienList.map((p) {
                      final rm = p.nomorRm.trim();
                      final label = rm.isNotEmpty ? '${p.nama} ($rm)' : p.nama;
                      return DropdownMenuItem(value: p.id, child: Text(label));
                    }).toList(),
                    onChanged: (v) => setState(() => _selectedPasienId = v),
                    decoration: const InputDecoration(border: OutlineInputBorder(), contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14)),
                  ),
                const SizedBox(height: 12),

                const Text('Pilih Poli'),
                const SizedBox(height: 6),
                if (_loadingPoli)
                  const SizedBox(height: 56, child: Center(child: CircularProgressIndicator()))
                else if (_errorPoli != null)
                  Column(children: [
                    Text(_errorPoli!, style: const TextStyle(color: Colors.red)),
                    TextButton.icon(onPressed: _loadPoli, icon: const Icon(Icons.refresh), label: const Text('Coba lagi'))
                  ])
                else
                  DropdownButtonFormField<String>(
                    value: _selectedPoliId,
                    items: _poliList.map((p) => DropdownMenuItem(value: p.id, child: Text(p.namaPoli))).toList(),
                    onChanged: (v) => setState(() => _selectedPoliId = v),
                    decoration: const InputDecoration(border: OutlineInputBorder(), contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14)),
                  ),
                const SizedBox(height: 12),

                const Text('Tanggal Berobat'),
                const SizedBox(height: 6),
                GestureDetector(
                  onTap: _pickDate,
                  child: AbsorbPointer(
                    child: TextFormField(controller: TextEditingController(text: tanggalDisplay), decoration: const InputDecoration(border: OutlineInputBorder(), suffixIcon: Icon(Icons.calendar_today))),
                  ),
                ),
                const SizedBox(height: 12),

                const Text('Keluhan'),
                const SizedBox(height: 6),
                TextFormField(controller: _keluhanController, maxLines: 4, decoration: const InputDecoration(border: OutlineInputBorder(), alignLabelWithHint: true)),
                const SizedBox(height: 12),

                const Text('Obat Diberikan'),
                const SizedBox(height: 6),
                Column(children: _obatChecked.keys.map((obat) {
                  return CheckboxListTile(
                    title: Text(obat),
                    value: _obatChecked[obat],
                    onChanged: (v) => setState(() => _obatChecked[obat] = v ?? false),
                    controlAffinity: ListTileControlAffinity.trailing,
                    contentPadding: EdgeInsets.zero,
                  );
                }).toList()),
                const SizedBox(height: 12),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _submitting ? null : _submit,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12.0),
                      child: _submitting ? const SizedBox(height: 16, width: 16, child: CircularProgressIndicator(strokeWidth: 2)) : const Text('Simpan'),
                    ),
                  ),
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
