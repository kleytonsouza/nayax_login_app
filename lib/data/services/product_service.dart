import 'package:nayax_login_app/data/models/product_model.dart';

abstract interface class ProductService {
  Future<List<Product>> getProducts();
}