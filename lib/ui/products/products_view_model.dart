import 'package:flutter/foundation.dart';
import 'package:nayax_login_app/data/models/product_model.dart';
import 'package:nayax_login_app/data/repositories/product_repository.dart';

class ProductsViewModel extends ChangeNotifier {
  final ProductRepository _productRepository;

  ProductsViewModel(this._productRepository);

  List<Product> products = [];
  bool isLoading = false;
  String? errorMessage;

  Future<void> loadProducts() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      products = await _productRepository.getProducts();
    } catch (_) {
      errorMessage = 'Não foi possível carregar os produtos. Tente novamente.';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}