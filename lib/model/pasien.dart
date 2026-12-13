// lib/model/pasien.dart
import 'dart:convert';

class Pasien {
  String? id;
  String nomorRm;
  String nama;
  DateTime tanggalLahir;
  int nomorTelepon;
  String alamat;

  /// transaksi disimpan sebagai List<Map<String,dynamic>> jika MockAPI support JSON/Array.
  /// Jika MockAPI menyimpan transaksi sebagai JSON string, factory akan mencoba decode.
  List<Map<String, dynamic>>? transaksi;

  Pasien({
    this.id,
    required this.nomorRm,
    required this.nama,
    required this.tanggalLahir,
    required this.nomorTelepon,
    required this.alamat,
    this.transaksi,
  });

  factory Pasien.fromJson(Map<String, dynamic> json) {
    List<Map<String, dynamic>>? parsedTransaksi;
    try {
      final t = json['transaksi'];
      if (t is List) {
        parsedTransaksi = List<Map<String, dynamic>>.from(t.map((e) => Map<String, dynamic>.from(e as Map)));
      } else if (t is String && t.isNotEmpty) {
        // kalau MockAPI menyimpan sebagai stringified JSON
        final dec = jsonDecode(t);
        if (dec is List) {
          parsedTransaksi = List<Map<String, dynamic>>.from(dec.map((e) => Map<String, dynamic>.from(e as Map)));
        }
      }
    } catch (_) {
      parsedTransaksi = null;
    }

    return Pasien(
      id: json['id']?.toString(),
      nomorRm: (json['nomor_rm'] ?? '').toString(),
      nama: (json['nama'] ?? '').toString(),
      tanggalLahir: json['tanggal_lahir'] != null
          ? DateTime.tryParse(json['tanggal_lahir'].toString()) ?? DateTime.now()
          : DateTime.now(),
      nomorTelepon: int.tryParse((json['nomor_telepon'] ?? '0').toString()) ?? 0,
      alamat: (json['alamat'] ?? '').toString(),
      transaksi: parsedTransaksi,
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
      'nomor_rm': nomorRm,
      'nama': nama,
      'tanggal_lahir': tanggalLahir.toIso8601String(),
      'nomor_telepon': nomorTelepon,
      'alamat': alamat,
    };

    if (transaksi != null) {
      map['transaksi'] = transaksi;
    }

    return map;
  }
}
