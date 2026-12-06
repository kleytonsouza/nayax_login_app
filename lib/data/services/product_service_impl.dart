import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:nayax_login_app/data/models/product_model.dart';
import 'package:nayax_login_app/data/services/product_service.dart';

class ProductServiceImpl implements ProductService {
  final http.Client client;
  final String baseUrl;

  ProductServiceImpl({
    required this.client,
    required this.baseUrl,
  });

  @override
  Future<List<Product>> getProducts() async {
    final uri = Uri.parse('$baseUrl/products').replace(
      queryParameters: {
        'limit': '30',
        'skip': '0',
        'sortBy': 'title',
        'order': 'asc',
      },
    );

    final response = await client.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Não foi possível carregar os produtos.');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final productsJson = data['products'] as List<dynamic>;

    return productsJson
        .map(
          (product) => Product.fromJson(
            product as Map<String, dynamic>,
          ),
        )
        .toList();
  }
}