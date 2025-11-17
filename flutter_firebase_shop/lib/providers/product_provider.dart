import 'package:flutter/foundation.dart';
import '../models/product_model.dart';
import '../services/product_service.dart';

class ProductProvider extends ChangeNotifier {
  final ProductService _productService = ProductService();
  List<ProductModel> _products = [];
  List<String> _categories = [];
  String? _selectedCategory;
  bool _isLoading = false;

  List<ProductModel> get products => _products;
  List<String> get categories => _categories;
  String? get selectedCategory => _selectedCategory;
  bool get isLoading => _isLoading;

  List<ProductModel> get filteredProducts {
    if (_selectedCategory == null || _selectedCategory == 'All') {
      return _products;
    }
    return _products.where((p) => p.category == _selectedCategory).toList();
  }

  void setSelectedCategory(String? category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void loadProducts() {
    _productService.getProducts().listen((products) {
      _products = products;
      notifyListeners();
    });
  }

  Future<void> loadCategories() async {
    try {
      _categories = ['All', ...await _productService.getCategories()];
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print('Error loading categories: $e');
      }
    }
  }

  Future<void> addProduct(ProductModel product) async {
    try {
      _isLoading = true;
      notifyListeners();

      await _productService.addProduct(product);
    } catch (e) {
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateProduct(String productId, ProductModel product) async {
    try {
      _isLoading = true;
      notifyListeners();

      await _productService.updateProduct(productId, product);
    } catch (e) {
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteProduct(String productId) async {
    try {
      await _productService.deleteProduct(productId);
    } catch (e) {
      rethrow;
    }
  }
}
