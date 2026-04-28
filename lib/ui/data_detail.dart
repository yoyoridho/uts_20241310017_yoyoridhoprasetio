import 'package:flutter/material.dart';
import 'menu_kantin.dart';
import 'data_form.dart';

class DataDetail extends StatefulWidget {
  final MenuKantin menu;
  final Function(MenuKantin) onEditMenu;
  final VoidCallback onDeleteMenu;

  const DataDetail({
    super.key,
    required this.menu,
    required this.onEditMenu,
    required this.onDeleteMenu,
  });

  @override
  State<DataDetail> createState() => _DataDetailState();
}

class _DataDetailState extends State<DataDetail> {
  late MenuKantin menu;

  @override
  void initState() {
    super.initState();
    menu = widget.menu;
  }

  Future<void> bukaEditDetail() async {
    final MenuKantin? menuEdit = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DataForm(
          menuEdit: menu,
        ),
      ),
    );

    if (menuEdit != null) {
      widget.onEditMenu(menuEdit);

      setState(() {
        menu = menuEdit;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Data menu berhasil diperbarui'),
        ),
      );
    }
  }

  Future<void> konfirmasiHapusDetail() async {
    final bool? setuju = await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Hapus Menu'),
          content: Text(
            'Apakah kamu yakin ingin menghapus ${menu.nama}?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text('Batal'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );

    if (setuju == true) {
      widget.onDeleteMenu();

      if (!mounted) return;
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange.shade50,
      appBar: AppBar(
        title: const Text('Detail Menu Kantin'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: bukaEditDetail,
            icon: const Icon(Icons.edit),
          ),
          IconButton(
            onPressed: konfirmasiHapusDetail,
            icon: const Icon(Icons.delete),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 45,
                    backgroundColor: Colors.white,
                    child: Icon(
                      menu.isHemat ? Icons.savings : Icons.fastfood,
                      size: 48,
                      color: menu.isHemat ? Colors.green : Colors.orange,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    menu.nama,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: menu.isHemat ? Colors.green : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      menu.isHemat ? 'Menu Hemat Mahasiswa' : 'Menu Reguler',
                      style: TextStyle(
                        color: menu.isHemat ? Colors.white : Colors.orange,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.07),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  DetailRow(
                    judul: 'Kategori',
                    isi: menu.kategori,
                    icon: Icons.category,
                  ),
                  DetailRow(
                    judul: 'Harga',
                    isi: 'Rp ${menu.harga}',
                    icon: Icons.payments,
                  ),
                  DetailRow(
                    judul: 'Lokasi',
                    isi: menu.lokasi,
                    icon: Icons.location_on,
                  ),
                  DetailRow(
                    judul: 'Status',
                    isi: menu.isHemat
                        ? 'Cocok untuk mahasiswa hemat'
                        : 'Harga menu reguler',
                    icon: Icons.info,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Deskripsi Menu',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    menu.deskripsi,
                    style: const TextStyle(
                      fontSize: 15,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 13),
                    ),
                    onPressed: bukaEditDetail,
                    icon: const Icon(Icons.edit),
                    label: const Text('Edit'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 13),
                    ),
                    onPressed: konfirmasiHapusDetail,
                    icon: const Icon(Icons.delete),
                    label: const Text('Hapus'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


class DetailRow extends StatelessWidget {
  final String judul;
  final String isi;
  final IconData icon;

  const DetailRow({
    super.key,
    required this.judul,
    required this.isi,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: Colors.orange.shade100,
            child: Icon(
              icon,
              size: 20,
              color: Colors.orange,
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            width: 80,
            child: Text(
              judul,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Text(': '),
          Expanded(
            child: Text(isi),
          ),
        ],
      ),
    );
  }
}