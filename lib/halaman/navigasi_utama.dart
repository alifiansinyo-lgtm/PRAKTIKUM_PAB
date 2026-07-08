import 'package:flutter/material.dart';
import 'package:ujian_dosbim_pab/model/model_produk.dart';
import 'package:ujian_dosbim_pab/halaman/halaman_beranda.dart';
import 'package:ujian_dosbim_pab/halaman/halaman_katalog.dart';
import 'package:ujian_dosbim_pab/halaman/halaman_keranjang.dart';
import 'package:ujian_dosbim_pab/halaman/halaman_profil.dart';

class NavigasiUtama extends StatefulWidget {
  const NavigasiUtama({super.key});

  @override
  State<NavigasiUtama> createState() => _NavigasiUtamaState();
}

class _NavigasiUtamaState extends State<NavigasiUtama> {
  int _indexSekarang = 0;
  List<Product> daftarKeranjang = [];

  void tambahKeKeranjang(Product produk) {
    setState(() {
      daftarKeranjang.add(produk);
    });
  }

  void hapusDariKeranjang(int id) {
    setState(() {
      daftarKeranjang.removeWhere((item) => item.id == id);
    });
  }

  void kosongkanKeranjang() {
    setState(() {
      daftarKeranjang.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> layar = [
      HalamanBeranda(onAddToCart: tambahKeKeranjang),
      HalamanKatalog(onAddToCart: tambahKeKeranjang),
      HalamanKeranjang(cartItems: daftarKeranjang, onRemove: hapusDariKeranjang, onClear: kosongkanKeranjang),
      const HalamanProfil(),
    ];

    return Scaffold(
      body: layar[_indexSekarang],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indexSekarang,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _indexSekarang = index;
          });
        },
        items: [
          const BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          const BottomNavigationBarItem(icon: Icon(Icons.assignment), label: 'Katalog'),
          BottomNavigationBarItem(
            icon: Badge(
              label: Text(daftarKeranjang.length.toString()),
              isLabelVisible: daftarKeranjang.isNotEmpty,
              child: const Icon(Icons.shopping_cart),
            ),
            label: 'Keranjang',
          ),
          const BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}