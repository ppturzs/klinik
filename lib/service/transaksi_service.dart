// lib/service/transaksi_service.dart
import 'package:dio/dio.dart';
import '../helpers/api_client.dart';

class TransaksiService {
  /// Kirim payload transaksi ke endpoint 'transaksi' (POST)
  /// payload contoh:
  /// {
  ///   "pasien_id": "...",
  ///   "poli_id": "...",
  ///   "tanggal_berobat": "2025-11-20",
  ///   "keluhan": "...",
  ///   "obat": ["Paracetamol"]
  /// }
  Future<Map<String, dynamic>> simpan(Map<String, dynamic> payload) async {
    final Response response = await ApiClient().post('transaksi', payload);
    return (response.data as Map<String, dynamic>);
  }
}
