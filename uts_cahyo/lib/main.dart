import 'package:flutter/material.dart';

// MODEL
class Menu {
  final String nama;
  final double harga;
  final String gambar;

  Menu({required this.nama, required this.harga, required this.gambar});
}

class Pesanan {
  final Menu menu;
  int jumlah;

  Pesanan({required this.menu, this.jumlah = 1});

  double get totalHarga => menu.harga * jumlah;
}


final List<Menu> menuList = [
  Menu(
      nama: "Nasi Goreng Spesial",
      harga: 20000,
      gambar: 'lib/assets/nasi goreng.jpg'),
  Menu(
      nama: "Ayam Geprek",
      harga: 25000,
      gambar: 'lib/assets/ayam geprek.jpg'),
  Menu(
      nama: "Mie Ayam Bakso",
      harga: 18000,
      gambar: 'lib/assets/mie ayam bakso.jpg'),
  Menu(
      nama: "Jus Alpukat",
      harga: 12000,
      gambar: 'lib/assets/jus_alpukat.jpg'),
];

List<Pesanan> pesananList = [];

void main() {
  runApp(const AppPemesanan());
}

class AppPemesanan extends StatelessWidget {
  const AppPemesanan({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Aplikasi Pemesanan",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.orange),
      home: const MenuView(),
    );
  }
}

// VIEW MENU
class MenuView extends StatefulWidget {
  const MenuView({super.key});

  @override
  State<MenuView> createState() => _MenuViewState();
}

class _MenuViewState extends State<MenuView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Menu"),
        centerTitle: true,
        backgroundColor: Colors.orange,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // 2 kolom
          childAspectRatio: 0.75,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: menuList.length,
        itemBuilder: (context, index) {
          final menu = menuList[index];
          return Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            elevation: 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                  child: Image.network(
                    menu.gambar,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(menu.nama,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                      const SizedBox(height: 4),
                      Text("Rp ${menu.harga.toStringAsFixed(0)}",
                          style: const TextStyle(color: Colors.orange, fontSize: 13)),
                    ],
                  ),
                ),
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove_circle, color: Colors.red),
                      onPressed: () {
                        setState(() {
                          final existing = pesananList.indexWhere((p) => p.menu == menu);
                          if (existing >= 0) {
                            if (pesananList[existing].jumlah > 1) {
                              pesananList[existing].jumlah--;
                            } else {
                              pesananList.removeAt(existing);
                            }
                          }
                        });
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.add_circle, color: Colors.green),
                      onPressed: () {
                        setState(() {
                          final existing = pesananList.indexWhere((p) => p.menu == menu);
                          if (existing >= 0) {
                            pesananList[existing].jumlah++;
                          } else {
                            pesananList.add(Pesanan(menu: menu));
                          }
                        });
                      },
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.orange,
        icon: const Icon(Icons.shopping_cart),
        label: const Text("Pesanan"),
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const PesananView()));
        },
      ),
    );
  }
}

// VIEW PESANAN
class PesananView extends StatefulWidget {
  const PesananView({super.key});

  @override
  State<PesananView> createState() => _PesananViewState();
}

class _PesananViewState extends State<PesananView> {
  @override
  Widget build(BuildContext context) {
    int totalMenu = pesananList.length;
    int totalJumlahPesanan = pesananList.fold(0, (sum, p) => sum + p.jumlah);
    double totalHargaPesanan = pesananList.fold(0, (sum, p) => sum + p.totalHarga);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Pesanan Saya"),
        centerTitle: true,
        backgroundColor: Colors.orange,
      ),
      body: pesananList.isEmpty
          ? const Center(child: Text("Belum ada pesanan", style: TextStyle(fontSize: 16)))
          : ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: pesananList.length,
              itemBuilder: (context, index) {
                final pesanan = pesananList[index];
                return Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 3,
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        pesanan.menu.gambar,
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(pesanan.menu.nama,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Harga: Rp ${pesanan.menu.harga.toStringAsFixed(0)}"),
                        Text("Jumlah: ${pesanan.jumlah}"),
                        Text("Total: Rp ${pesanan.totalHarga.toStringAsFixed(0)}"),
                      ],
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove_circle, color: Colors.red),
                          onPressed: () {
                            setState(() {
                              if (pesanan.jumlah > 1) {
                                pesanan.jumlah--;
                              } else {
                                pesananList.removeAt(index);
                              }
                            });
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.add_circle, color: Colors.green),
                          onPressed: () {
                            setState(() {
                              pesanan.jumlah++;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        color: Colors.orange.shade100,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Total Menu: $totalMenu", style: const TextStyle(fontWeight: FontWeight.bold)),
            Text("Total Jumlah Pesanan: $totalJumlahPesanan"),
            Text(
              "Total Harga Pesanan: Rp ${totalHargaPesanan.toStringAsFixed(0)}",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}