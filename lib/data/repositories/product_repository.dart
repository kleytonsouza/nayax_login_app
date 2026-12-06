import 'package:nayax_login_app/data/models/product_model.dart';
import 'package:nayax_login_app/data/services/product_service.dart';

abstract interface class ProductRepository {
  Future<List<Product>> getProducts();
}

class ProductRepositoryImpl implements ProductRepository {
  final ProductService _productService;

  ProductRepositoryImpl(this._productService);

  @override
  Future<List<Product>> getProducts() {
    return _productService.getProducts();
  }
}
