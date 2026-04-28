import 'package:flutter/material.dart';
import 'menu_kantin.dart';
import 'data_form.dart';
import 'data_detail.dart';

class DataPage extends StatefulWidget {
  const DataPage({super.key});

  @override
  State<DataPage> createState() => _DataPageState();
}

class _DataPageState extends State<DataPage> {
  final TextEditingController cariController = TextEditingController();

  String kataCari = '';
  String filterKategori = 'Semua';

  final List<MenuKantin> daftarMenu = [
    MenuKantin(
      nama: 'Nasi Goreng Spesial',
      kategori: 'Makanan Berat',
      harga: 15000,
      lokasi: 'Kantin Utama',
      deskripsi:
          'Nasi goreng dengan telur, ayam suwir, dan kerupuk. Cocok untuk makan siang setelah kuliah.',
    ),
    MenuKantin(
      nama: 'Ayam Geprek',
      kategori: 'Makanan Pedas',
      harga: 18000,
      lokasi: 'Kantin Timur',
      deskripsi:
          'Ayam goreng tepung dengan sambal pedas dan nasi hangat. Menu favorit mahasiswa.',
    ),
    MenuKantin(
      nama: 'Mie Ayam Bakso',
      kategori: 'Makanan Kuah',
      harga: 16000,
      lokasi: 'Kantin Barat',
      deskripsi: 'Mie ayam dengan tambahan bakso, sayur, dan kuah gurih.',
    ),
    MenuKantin(
      nama: 'Es Teh Manis',
      kategori: 'Minuman',
      harga: 5000,
      lokasi: 'Kantin Utama',
      deskripsi:
          'Minuman teh manis dingin yang segar dan cocok diminum setelah makan.',
    ),
    MenuKantin(
      nama: 'Roti Bakar Cokelat',
      kategori: 'Camilan',
      harga: 10000,
      lokasi: 'Kantin Samping',
      deskripsi:
          'Roti bakar isi cokelat yang cocok untuk camilan saat jeda kuliah.',
    ),
  ];

  @override
  void dispose() {
    cariController.dispose();
    super.dispose();
  }

  List<String> get daftarKategori {
    final kategoriUnik = daftarMenu.map((menu) => menu.kategori).toSet().toList();
    kategoriUnik.sort();

    final semuaKategori = ['Semua', 'Menu Hemat', ...kategoriUnik];

    if (!semuaKategori.contains(filterKategori)) {
      filterKategori = 'Semua';
    }

    return semuaKategori;
  }

  List<MenuKantin> get hasilMenu {
    return daftarMenu.where((menu) {
      final keyword = kataCari.toLowerCase();

      final cocokCari = menu.nama.toLowerCase().contains(keyword) ||
          menu.kategori.toLowerCase().contains(keyword) ||
          menu.lokasi.toLowerCase().contains(keyword);

      final cocokFilter = filterKategori == 'Semua' ||
          menu.kategori == filterKategori ||
          (filterKategori == 'Menu Hemat' && menu.isHemat);

      return cocokCari && cocokFilter;
    }).toList();
  }

  int get jumlahMenuHemat {
    return daftarMenu.where((menu) => menu.isHemat).length;
  }

  int get hargaTermurah {
    if (daftarMenu.isEmpty) return 0;

    int termurah = daftarMenu.first.harga;
    for (var menu in daftarMenu) {
      if (menu.harga < termurah) {
        termurah = menu.harga;
      }
    }

    return termurah;
  }

  void tambahMenu(MenuKantin menuBaru) {
    setState(() {
      daftarMenu.add(menuBaru);
    });
  }

  void editMenu(int index, MenuKantin menuBaru) {
    if (index < 0 || index >= daftarMenu.length) return;

    setState(() {
      daftarMenu[index] = menuBaru;
    });
  }

  void hapusMenu(int index) {
    if (index < 0 || index >= daftarMenu.length) return;

    final namaMenu = daftarMenu[index].nama;

    setState(() {
      daftarMenu.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$namaMenu berhasil dihapus'),
      ),
    );
  }

  Future<void> bukaFormTambah() async {
    final MenuKantin? menuBaru = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const DataForm(),
      ),
    );

    if (menuBaru != null) {
      tambahMenu(menuBaru);

      final indexBaru = daftarMenu.length - 1;

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Menu baru berhasil ditambahkan'),
        ),
      );

      bukaDetail(indexBaru);
    }
  }

  Future<void> bukaFormEdit(int index) async {
    final MenuKantin? menuEdit = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DataForm(
          menuEdit: daftarMenu[index],
        ),
      ),
    );

    if (menuEdit != null) {
      editMenu(index, menuEdit);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Data menu berhasil diedit'),
        ),
      );
    }
  }

  Future<void> konfirmasiHapus(int index) async {
    if (index < 0 || index >= daftarMenu.length) return;

    final bool? setuju = await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Hapus Menu'),
          content: Text(
            'Yakin ingin menghapus ${daftarMenu[index].nama}?',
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
      hapusMenu(index);
    }
  }

  void bukaDetail(int index) {
    if (index < 0 || index >= daftarMenu.length) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DataDetail(
          menu: daftarMenu[index],
          onEditMenu: (menuEdit) {
            editMenu(index, menuEdit);
          },
          onDeleteMenu: () {
            hapusMenu(index);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final menuTampil = hasilMenu;

    return Scaffold(
      backgroundColor: Colors.orange.shade50,
      appBar: AppBar(
        title: const Text('Menu Kantin Mahasiswa'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 18),
            decoration: BoxDecoration(
              color: Colors.orange,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(26),
                bottomRight: Radius.circular(26),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.orange.withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                InfoBox(
                  judul: 'Total',
                  isi: '${daftarMenu.length}',
                  icon: Icons.restaurant_menu,
                ),
                const SizedBox(width: 8),
                InfoBox(
                  judul: 'Hemat',
                  isi: '$jumlahMenuHemat',
                  icon: Icons.savings,
                ),
                const SizedBox(width: 8),
                InfoBox(
                  judul: 'Termurah',
                  isi: hargaTermurah == 0 ? '-' : 'Rp$hargaTermurah',
                  icon: Icons.payments,
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                TextField(
                  controller: cariController,
                  onChanged: (value) {
                    setState(() {
                      kataCari = value;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Cari menu...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    suffixIcon: kataCari.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () {
                              setState(() {
                                cariController.clear();
                                kataCari = '';
                              });
                            },
                          )
                        : null,
                  ),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: filterKategori,
                  decoration: const InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    prefixIcon: Icon(Icons.filter_list),
                    labelText: 'Filter',
                  ),
                  items: daftarKategori.map((kategori) {
                    return DropdownMenuItem(
                      value: kategori,
                      child: Text(kategori),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      filterKategori = value ?? 'Semua';
                    });
                  },
                ),
              ],
            ),
          ),

          Expanded(
            child: menuTampil.isEmpty
                ? const EmptyMenu()
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    itemCount: menuTampil.length,
                    itemBuilder: (context, index) {
                      final menu = menuTampil[index];
                      final indexAsli = daftarMenu.indexOf(menu);

                      return MenuItemCard(
                        menu: menu,
                        onTap: () {
                          bukaDetail(indexAsli);
                        },
                        onEdit: () {
                          bukaFormEdit(indexAsli);
                        },
                        onDelete: () {
                          konfirmasiHapus(indexAsli);
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        onPressed: bukaFormTambah,
        icon: const Icon(Icons.add),
        label: const Text('Tambah'),
      ),
    );
  }
}

class InfoBox extends StatelessWidget {
  final String judul;
  final String isi;
  final IconData icon;

  const InfoBox({
    super.key,
    required this.judul,
    required this.isi,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 74,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.96),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: Colors.orange,
              size: 24,
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isi,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    judul,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MenuItemCard extends StatelessWidget {
  final MenuKantin menu;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const MenuItemCard({
    super.key,
    required this.menu,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: CircleAvatar(
          radius: 28,
          backgroundColor: menu.isHemat ? Colors.green : Colors.orange,
          child: Icon(
            menu.isHemat ? Icons.savings : Icons.fastfood,
            color: Colors.white,
          ),
        ),
        title: Text(
          menu.nama,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text('${menu.kategori} • ${menu.lokasi}'),
            const SizedBox(height: 4),
            Row(
              children: [
                Text(
                  'Rp ${menu.harga}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.deepOrange,
                  ),
                ),
                if (menu.isHemat) ...[
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green.shade100,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Hemat',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            if (value == 'edit') {
              onEdit();
            } else if (value == 'hapus') {
              onDelete();
            }
          },
          itemBuilder: (context) {
            return const [
              PopupMenuItem(
                value: 'edit',
                child: Row(
                  children: [
                    Icon(Icons.edit),
                    SizedBox(width: 8),
                    Text('Edit'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'hapus',
                child: Row(
                  children: [
                    Icon(Icons.delete, color: Colors.red),
                    SizedBox(width: 8),
                    Text('Hapus'),
                  ],
                ),
              ),
            ];
          },
        ),
        onTap: onTap,
      ),
    );
  }
}

class EmptyMenu extends StatelessWidget {
  const EmptyMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.no_food,
            size: 70,
            color: Colors.orange.shade300,
          ),
          const SizedBox(height: 12),
          const Text(
            'Menu tidak ditemukan',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Coba cari menu lain atau ubah filter.',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}