import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:nayax_login_app/data/models/product_model.dart';

abstract interface class ProductService {
  Future<List<Product>> getProducts({
    required int skip,
    required int limit,
    String? category,
  });

  Future<List<String>> getCategories();
}

class ProductServiceImpl implements ProductService {
  final http.Client client;
  final String baseUrl;

  ProductServiceImpl({required this.client, required this.baseUrl});

  @override
  Future<List<Product>> getProducts({
    required int skip,
    required int limit,
    String? category,
  }) async {
    final baseUri = Uri.parse(baseUrl);

    final uri = baseUri.replace(
      pathSegments: [
        ...baseUri.pathSegments.where((segment) => segment.isNotEmpty),
        'products',
        if (category != null) ...['category', category],
      ],
      queryParameters: {
        'limit': '$limit',
        'skip': '$skip',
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
        .map((product) => Product.fromJson(product as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<List<String>> getCategories() async {
    final uri = Uri.parse('$baseUrl/products/category-list');
    final response = await client.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Não foi possível carregar as categorias.');
    }

    final categoriesJson = jsonDecode(response.body) as List<dynamic>;
    return categoriesJson.cast<String>().toList();
  }
}
