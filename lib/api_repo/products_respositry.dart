import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/products_model.dart';

class ProductsRepository {
  final String baseUrl = "https://fakestoreapi.com/products";

  Future<List<ProductsModel>> fetchProducts() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => ProductsModel.fromJson(e)).toList();
    } else {
      return []; // ✅ Never return null
    }
  }
}

