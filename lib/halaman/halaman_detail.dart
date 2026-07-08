import 'package:flutter/material.dart';
import 'package:ujian_dosbim_pab/model/model_produk.dart';

class HalamanDetail extends StatelessWidget {
  final Product product;
  final Function(Product) onAddToCart;

  const HalamanDetail({super.key, required this.product, required this.onAddToCart});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.title, maxLines: 1)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Image.network(product.image, height: 250, fit: BoxFit.contain)),
            const SizedBox(height: 20),
            Text(product.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text('\$${product.price}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.red)),
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.star, color: Colors.orange, size: 20),
                Text(' ${product.rating} | Kategori: ${product.category}', style: const TextStyle(fontSize: 14)),
              ],
            ),
            const Divider(height: 30),
            const Text('Deskripsi Lengkap:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
           Text(product.description, style: const TextStyle(fontSize: 14, height: 1.4), textAlign: TextAlign.justify),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () {
                  onAddToCart(product);
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Berhasil dimasukkan ke keranjang!')));
                },
                icon: const Icon(Icons.shopping_cart),
                label: const Text('TAMBAH KE KERANJANG', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}