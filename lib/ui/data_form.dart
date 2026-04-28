import 'package:flutter/material.dart';
import 'menu_kantin.dart';

class DataForm extends StatefulWidget {
  final MenuKantin? menuEdit;

  const DataForm({
    super.key,
    this.menuEdit,
  });

  @override
  State<DataForm> createState() => _DataFormState();
}

class _DataFormState extends State<DataForm> {
  final TextEditingController namaController = TextEditingController();
  final TextEditingController kategoriController = TextEditingController();
  final TextEditingController hargaController = TextEditingController();
  final TextEditingController lokasiController = TextEditingController();
  final TextEditingController deskripsiController = TextEditingController();

  bool get sedangEdit {
    return widget.menuEdit != null;
  }

  @override
  void initState() {
    super.initState();

    if (sedangEdit) {
      namaController.text = widget.menuEdit!.nama;
      kategoriController.text = widget.menuEdit!.kategori;
      hargaController.text = widget.menuEdit!.harga.toString();
      lokasiController.text = widget.menuEdit!.lokasi;
      deskripsiController.text = widget.menuEdit!.deskripsi;
    }
  }

  void simpanData() {
    String nama = namaController.text.trim();
    String kategori = kategoriController.text.trim();
    String lokasi = lokasiController.text.trim();
    String deskripsi = deskripsiController.text.trim();
    int harga = int.tryParse(hargaController.text.trim()) ?? 0;

    if (nama.isEmpty ||
        kategori.isEmpty ||
        lokasi.isEmpty ||
        deskripsi.isEmpty ||
        harga <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Semua data harus diisi dan harga harus angka.'),
        ),
      );
      return;
    }

    MenuKantin menuBaru = MenuKantin(
      nama: nama,
      kategori: kategori,
      harga: harga,
      lokasi: lokasi,
      deskripsi: deskripsi,
    );

    Navigator.pop(context, menuBaru);
  }

  @override
  void dispose() {
    namaController.dispose();
    kategoriController.dispose();
    hargaController.dispose();
    lokasiController.dispose();
    deskripsiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange.shade50,
      appBar: AppBar(
        title: Text(sedangEdit ? 'Edit Menu' : 'Tambah Menu'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 42,
                    backgroundColor: Colors.orange.shade100,
                    child: Icon(
                      sedangEdit ? Icons.edit : Icons.add_business,
                      size: 42,
                      color: Colors.orange,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    sedangEdit
                        ? 'Perbarui Data Menu Kantin'
                        : 'Masukkan Data Menu Kantin',
                    style: const TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Isi data dengan lengkap agar mahasiswa mudah memilih menu.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            FormInputField(
              controller: namaController,
              label: 'Nama Menu',
              hint: 'Contoh: Nasi Goreng',
              icon: Icons.restaurant,
            ),
            FormInputField(
              controller: kategoriController,
              label: 'Kategori',
              hint: 'Contoh: Makanan Berat / Minuman / Camilan',
              icon: Icons.category,
            ),
            FormInputField(
              controller: hargaController,
              label: 'Harga',
              hint: 'Contoh: 15000',
              icon: Icons.payments,
              keyboardType: TextInputType.number,
            ),
            FormInputField(
              controller: lokasiController,
              label: 'Lokasi Kantin',
              hint: 'Contoh: Kantin Utama',
              icon: Icons.location_on,
            ),
            FormInputField(
              controller: deskripsiController,
              label: 'Deskripsi',
              hint: 'Contoh: Menu favorit mahasiswa',
              icon: Icons.description,
              maxLines: 4,
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: simpanData,
                icon: Icon(sedangEdit ? Icons.save_as : Icons.save),
                label: Text(
                  sedangEdit ? 'Simpan Perubahan' : 'Simpan Menu',
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Bagian form dipisahkan menjadi widget sendiri.
class FormInputField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData icon;
  final TextInputType keyboardType;
  final int maxLines;

  const FormInputField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    this.keyboardType = TextInputType.text,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          prefixIcon: Icon(icon),
          filled: true,
          fillColor: Colors.white,
        ),
      ),
    );
  }
}