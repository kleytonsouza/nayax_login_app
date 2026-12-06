import 'package:nayax_login_app/data/models/product_model.dart';
import 'package:nayax_login_app/data/services/product_service.dart';

abstract interface class ProductRepository {
  Future<List<Product>> getProducts({
    required int skip,
    required int limit,
    String? category,
  });

  Future<List<String>> getCategories();
}

class ProductRepositoryImpl implements ProductRepository {
  final ProductService _productService;

  ProductRepositoryImpl(this._productService);

  @override
  Future<List<Product>> getProducts({
    required int skip,
    required int limit,
    String? category,
  }) {
    return _productService.getProducts(
      skip: skip,
      limit: limit,
      category: category,
    );
  }

  @override
  Future<List<String>> getCategories() {
    return _productService.getCategories();
  }
}
