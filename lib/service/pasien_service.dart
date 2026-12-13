// lib/service/pasien_service.dart
import 'package:dio/dio.dart';
import '../helpers/api_client.dart';
import '../model/pasien.dart';

class PasienService {
  final ApiClient _api = ApiClient();

  Future<List<Pasien>> listData() async {
    final Response resp = await _api.get('pasien'); // lowercase 'pasien'
    if (resp.data is List) {
      final List data = resp.data as List;
      return data.map((e) => Pasien.fromJson(e as Map<String, dynamic>)).toList();
    } else {
      return <Pasien>[];
    }
  }

  Future<Pasien> simpan(Pasien pasien) async {
    final Response resp = await _api.post('pasien', pasien.toJson());
    return Pasien.fromJson(resp.data as Map<String, dynamic>);
  }

  Future<Pasien> ubah(Pasien pasien, String id) async {
    final Response resp = await _api.put('pasien/$id', pasien.toJson());
    return Pasien.fromJson(resp.data as Map<String, dynamic>);
  }

  Future<Pasien> getById(String id) async {
    final Response resp = await _api.get('pasien/$id');
    return Pasien.fromJson(resp.data as Map<String, dynamic>);
  }

  Future<void> hapus(String id) async {
    await _api.delete('pasien/$id');
  }

  /// Tambah transaksi ke field `transaksi` di pasien (append).
  /// Melakukan GET pasien -> append -> PUT pasien/{id}
  Future<Pasien> tambahTransaksiKePasien(String pasienId, Map<String, dynamic> transaksi) async {
    // ambil pasien sekarang
    final Pasien pasien = await getById(pasienId);

    // existing transaksi
    final List<Map<String, dynamic>> existing = pasien.transaksi != null
        ? List<Map<String, dynamic>>.from(pasien.transaksi!)
        : <Map<String, dynamic>>[];

    // tambahkan id sederhana agar unik (opsional)
    final Map<String, dynamic> transaksiWithId = {
      'id': DateTime.now().microsecondsSinceEpoch.toString(),
      ...transaksi,
    };

    existing.add(transaksiWithId);

    // siapkan body (gunakan pasien.toJson() agar field lain tetap ada)
    final Map<String, dynamic> body = pasien.toJson();
    body['transaksi'] = existing;

    // PUT update pasien (endpoint 'pasien' lowercase)
    final Response resp = await _api.put('pasien/$pasienId', body);

    return Pasien.fromJson(resp.data as Map<String, dynamic>);
  }
}
