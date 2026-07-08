import 'package:flutter/material.dart';
import 'package:ujian_dosbim_pab/model/model_produk.dart';
import 'package:ujian_dosbim_pab/layanan/layanan_api.dart';
import 'package:ujian_dosbim_pab/halaman/halaman_detail.dart';

class HalamanKatalog extends StatefulWidget {
  final Function(Product) onAddToCart;
  const HalamanKatalog({super.key, required this.onAddToCart});

  @override
  State<HalamanKatalog> createState() => _HalamanKatalogState();
}

class _HalamanKatalogState extends State<HalamanKatalog> {
  late Future<List<Product>> _futureProduk;
  List<Product> _semuaProduk = [];
  List<Product> _produkTerfilter = [];
  
  String _kataKunciCari = "";
  String _kategoriTerpilih = "Semua";

  @override
  void initState() {
    super.initState();
    _futureProduk = LayananApi().ambilProduk();
  }

  void _terapkanFilterDanCari() {
    setState(() {
      _produkTerfilter = _semuaProduk.where((product) {
        final cocokCari = product.title.toLowerCase().contains(_kataKunciCari.toLowerCase());
        final cocokKategori = (_kategoriTerpilih == "Semua") || 
            (product.category.toLowerCase() == _kategoriTerpilih.toLowerCase());
        return cocokCari && cocokKategori;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Katalog Produk REST API')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Cari Produk...',
                prefixIcon: Icon(Icons.search, color: Colors.red),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                _kataKunciCari = value;
                _terapkanFilterDanCari();
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: DropdownButtonFormField<String>(
              value: _kategoriTerpilih,
              decoration: const InputDecoration(border: OutlineInputBorder(), labelText: 'Kategori'),
              items: <String>['Semua', "men's clothing", "women's clothing", 'jewelery', 'electronics'].map((String value) {
                return DropdownMenuItem<String>(value: value, child: Text(value));
              }).toList(),
              onChanged: (value) {
                _kategoriTerpilih = value ?? "Semua";
                _terapkanFilterDanCari();
              },
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: FutureBuilder<List<Product>>(
              future: _futureProduk,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator(color: Colors.red));
                } else if (snapshot.hasError) {
                  return const Center(child: Text('Terjadi kesalahan data.'));
                }

                if (_semuaProduk.isEmpty && snapshot.hasData) {
                  _semuaProduk = snapshot.data!;
                  _produkTerfilter = _semuaProduk;
                }

                return ListView.builder(
                  itemCount: _produkTerfilter.length,
                  itemBuilder: (context, index) {
                    final item = _produkTerfilter[index];
                    return Card(
                      margin: const EdgeInsets.all(8.0),
                      child: ListTile(
                        leading: Image.network(item.image, width: 60, height: 60, fit: BoxFit.contain),
                        title: Text(item.title, maxLines: 2, style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text('\$${item.price}', style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                        trailing: IconButton(
                          icon: const Icon(Icons.add_shopping_cart, color: Colors.red),
                          onPressed: () {
                            widget.onAddToCart(item);
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Dimasukkan ke keranjang!')));
                          },
                        ),
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => HalamanDetail(product: item, onAddToCart: widget.onAddToCart)));
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}