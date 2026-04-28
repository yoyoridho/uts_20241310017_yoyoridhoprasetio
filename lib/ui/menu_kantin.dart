// Class model untuk menyimpan data menu kantin.
class MenuKantin {
  final String nama;
  final String kategori;
  final int harga;
  final String lokasi;
  final String deskripsi;

  MenuKantin({
    required this.nama,
    required this.kategori,
    required this.harga,
    required this.lokasi,
    required this.deskripsi,
  });

  bool get isHemat {
    return harga <= 12000;
  }
}