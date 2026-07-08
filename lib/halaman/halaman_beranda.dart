import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ujian_dosbim_pab/model/model_produk.dart';
import 'package:ujian_dosbim_pab/layanan/layanan_api.dart';
import 'package:ujian_dosbim_pab/halaman/halaman_detail.dart';

class HalamanBeranda extends StatefulWidget {
  final Function(Product) onAddToCart;
  const HalamanBeranda({super.key, required this.onAddToCart});

  @override
  State<HalamanBeranda> createState() => _HalamanBerandaState();
}

class _HalamanBerandaState extends State<HalamanBeranda> {
  String namaUser = "User";
  late Future<List<Product>> _futureProduk;

  @override
  void initState() {
    super.initState();
    _ambilNamaUser();
    _futureProduk = LayananApi().ambilProduk();
  }

  _ambilNamaUser() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      namaUser = prefs.getString('name') ?? "User";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Toko Online UNTAG')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text('Halo, $namaUser!', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.red)),
            ),
            SizedBox(
              height: 150,
              child: PageView(
                children: [
                  Container(margin: const EdgeInsets.symmetric(horizontal: 10), color: Colors.red, child: const Center(child: Text('Promo Spesial Dies Natalis UNTAG', style: TextStyle(color: Colors.white, fontSize: 18)))),
                  Container(margin: const EdgeInsets.symmetric(horizontal: 10), color: Colors.black87, child: const Center(child: Text('Diskon Belanja s.d 50%', style: TextStyle(color: Colors.white, fontSize: 18)))),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text('Kategori Terpopuler', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                children: ['Semua', 'Elektronik', 'Pakaian', 'Perhiasan'].map((kat) {
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 5),
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                    decoration: BoxDecoration(color: Colors.red.withOpacity(0.1), borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.red)),
                    child: Text(kat, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                  );
                }).toList(),
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text('Produk Utama', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
            FutureBuilder<List<Product>>(
              future: _futureProduk,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator(color: Colors.red));
                } else if (snapshot.hasError) {
                  return Padding(padding: const EdgeInsets.all(16.0), child: Text('Error: ${snapshot.error}'));
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('Produk tidak ditemukan'));
                }

                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 4,
                  itemBuilder: (context, index) {
                    final item = snapshot.data![index];
                    return ListTile(
                      leading: Image.network(item.image, width: 50, height: 50, errorBuilder: (c, e, s) => const Icon(Icons.broken_image)),
                      title: Text(item.title, maxLines: 1),
                      subtitle: Text('\$${item.price}'),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => HalamanDetail(product: item, onAddToCart: widget.onAddToCart)));
                      },
                    );
                  },
                );
              },
            )
          ],
        ),
      ),
    );
  }
}