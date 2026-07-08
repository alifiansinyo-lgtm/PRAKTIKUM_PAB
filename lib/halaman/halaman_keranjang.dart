import 'package:flutter/material.dart';
import 'package:ujian_dosbim_pab/model/model_produk.dart';

class HalamanKeranjang extends StatelessWidget {
  final List<Product> cartItems;
  final Function(int) onRemove;
  final Function() onClear;

  const HalamanKeranjang({super.key, required this.cartItems, required this.onRemove, required this.onClear});

  double get totalHarga => cartItems.fold(0, (sum, item) => sum + item.price);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Keranjang Belanja UNTAG')),
      body: cartItems.isEmpty
          ? const Center(child: Text('Keranjang belanja Anda kosong.'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) {
                      final item = cartItems[index];
                      return ListTile(
                        leading: Image.network(item.image, width: 40, height: 40),
                        title: Text(item.title, maxLines: 1),
                        subtitle: Text('\$${item.price}'),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => onRemove(item.id),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    border: Border(top: BorderSide(color: Colors.grey.shade300)),
                  ),
                  child: Column(
                    children: [
                      Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total Pembayaran:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          Text('\$${totalHarga.toStringAsFixed(2)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.red)),
                        ],
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        height: 45,
                        child: ElevatedButton(
                          onPressed: () {
                            onClear();
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Checkout berhasil! Terima kasih.')));
                          },
                          child: const Text('CHECKOUT'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}