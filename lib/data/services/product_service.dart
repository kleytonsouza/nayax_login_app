import 'package:nayax_login_app/data/models/product_model.dart';

abstract interface class ProductService {
  Future<List<Product>> getProducts({
    required int skip,
    required int limit,
    String? category,
  });

  Future<List<String>> getCategories();
}
