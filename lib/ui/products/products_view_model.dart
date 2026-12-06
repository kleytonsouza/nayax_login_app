import 'package:flutter/foundation.dart';
import 'package:nayax_login_app/data/models/product_model.dart';
import 'package:nayax_login_app/data/repositories/product_repository.dart';

class ProductsViewModel extends ChangeNotifier {
  final ProductRepository _productRepository;

  ProductsViewModel(this._productRepository);

  static const int pageSize = 20;

  List<Product> products = [];
  List<String> categories = [];

  String? selectedCategory;
  String? errorMessage;
  String? categoriesError;

  bool isLoading = false;
  bool isLoadingMore = false;
  bool hasMore = true;

  int _requestVersion = 0;
  bool _disposed = false;

  Future<void> loadInitialData() async {
    await Future.wait([loadProducts(), loadCategories()]);
  }

  Future<void> loadCategories() async {
    categoriesError = null;
    notifyListeners();

    try {
      final result = await _productRepository.getCategories();

      if (_disposed) return;

      categories = result;
    } catch (_) {
      if (_disposed) return;

      categoriesError = 'Não foi possível carregar as categorias.';
    }

    if (!_disposed) notifyListeners();
  }

  Future<void> loadProducts() async {
    final requestVersion = ++_requestVersion;

    products = [];
    hasMore = true;
    isLoading = true;
    isLoadingMore = false;
    errorMessage = null;
    notifyListeners();

    try {
      final result = await _productRepository.getProducts(
        skip: 0,
        limit: pageSize,
        category: selectedCategory,
      );

      if (_disposed || requestVersion != _requestVersion) return;

      products = result;
      hasMore = result.length == pageSize;
    } catch (_) {
      if (_disposed || requestVersion != _requestVersion) return;

      errorMessage = 'Não foi possível carregar os produtos.';
    } finally {
      if (!_disposed && requestVersion == _requestVersion) {
        isLoading = false;
        notifyListeners();
      }
    }
  }

  Future<void> loadMore() async {
    if (isLoading || isLoadingMore || !hasMore) return;

    final requestVersion = _requestVersion;

    isLoadingMore = true;
    errorMessage = null;
    notifyListeners();

    try {
      final result = await _productRepository.getProducts(
        skip: products.length,
        limit: pageSize,
        category: selectedCategory,
      );

      if (_disposed || requestVersion != _requestVersion) return;

      products = [...products, ...result];
      hasMore = result.length == pageSize;
    } catch (_) {
      if (_disposed || requestVersion != _requestVersion) return;

      errorMessage = 'Não foi possível carregar mais produtos.';
    } finally {
      if (!_disposed && requestVersion == _requestVersion) {
        isLoadingMore = false;
        notifyListeners();
      }
    }
  }

  Future<void> selectCategory(String? category) async {
    if (selectedCategory == category) return;

    selectedCategory = category;
    await loadProducts();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
