import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:ujian_dosbim_pab/model/model_produk.dart';

class LayananApi {
  static const String baseUrl = 'https://fakestoreapi.com/products';

  Future<List<Product>> ambilProduk() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body);
      return body.map((item) => Product.fromJson(item)).toList();
    } else {
      throw Exception('Gagal memuat data produk dari API');
    }
  }
}