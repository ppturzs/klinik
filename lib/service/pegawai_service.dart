import '../model/pegawai.dart';

class PegawaiService {
  static final List<Pegawai> _data = [
    Pegawai(
      nip: "P001",
      nama: "Dr. bela",
      tanggalLahir: "1985-03-15",
      nomorTelepon: "081234567890",
      email: "sarah.johnson@klinik.com",
      password: "dokter123",
    ),
    Pegawai(
      nip: "P002",
      nama: "Dr. lisda",
      tanggalLahir: "1980-07-22",
      nomorTelepon: "082345678901",
      email: "budi.santoso@klinik.com",
      password: "dokter123",
    ),
    Pegawai(
      nip: "P003",
      nama: "Dr. juniar",
      tanggalLahir: "1990-11-30",
      nomorTelepon: "083456789012",
      email: "maya.putri@klinik.com",
      password: "dokter123",
    ),
  ];

  Future<List<Pegawai>> listData() async {
    return _data;
  }

  Future<void> simpan(Pegawai pegawai) async {
    _data.add(pegawai);
  }

  Future<void> ubah(int index, Pegawai pegawai) async {
    _data[index] = pegawai;
  }

  Future<void> hapus(int index) async {
    _data.removeAt(index);
  }
}
