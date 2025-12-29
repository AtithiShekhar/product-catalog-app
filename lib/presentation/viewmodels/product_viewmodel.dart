import 'package:flutter/foundation.dart';
import 'package:product_catalog_app/data/models/product.dart';
import 'package:product_catalog_app/data/repositories/product_repository.dart';

enum ProductState { initial, loading, loaded, error, empty }

class ProductViewModel extends ChangeNotifier {
  final ProductRepository _productRepository;

  ProductViewModel(this._productRepository);

  ProductState _state = ProductState.initial;
  List<Product> _products = [];
  List<Product> _filteredProducts = [];
  List<String> _categories = [];
  String? _selectedCategory;
  String _searchQuery = '';
  String? _errorMessage;

  ProductState get state => _state;
  List<Product> get products => _filteredProducts;
  List<String> get categories => _categories;
  String? get selectedCategory => _selectedCategory;
  String? get errorMessage => _errorMessage;

  bool get isLoading => _state == ProductState.loading;
  bool get hasError => _state == ProductState.error;
  bool get isEmpty => _state == ProductState.empty;

  Future<void> loadProducts() async {
    _state = ProductState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _products = await _productRepository.getProducts();
      _filteredProducts = _products;
      
      if (_products.isEmpty) {
        _state = ProductState.empty;
      } else {
        _state = ProductState.loaded;
      }
      notifyListeners();
    } catch (e) {
      _state = ProductState.error;
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      notifyListeners();
    }
  }

  Future<void> loadCategories() async {
    try {
      _categories = await _productRepository.getCategories();
      notifyListeners();
    } catch (e) {
      debugPrint('Failed to load categories: $e');
    }
  }

  Future<void> filterByCategory(String? category) async {
    _selectedCategory = category;
    _state = ProductState.loading;
    notifyListeners();

    try {
      if (category == null || category.isEmpty) {
        _filteredProducts = _products;
      } else {
        final categoryProducts = await _productRepository.getProductsByCategory(category);
        _filteredProducts = categoryProducts;
      }
      
      _applySearch();
      
      _state = _filteredProducts.isEmpty ? ProductState.empty : ProductState.loaded;
      notifyListeners();
    } catch (e) {
      _state = ProductState.error;
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      notifyListeners();
    }
  }

  void searchProducts(String query) {
    _searchQuery = query.toLowerCase();
    _applySearch();
    notifyListeners();
  }

  void _applySearch() {
    if (_searchQuery.isEmpty) {
      if (_selectedCategory == null || _selectedCategory!.isEmpty) {
        _filteredProducts = _products;
      }
      return;
    }

    _filteredProducts = _filteredProducts.where((product) {
      return product.title.toLowerCase().contains(_searchQuery) ||
          product.description.toLowerCase().contains(_searchQuery);
    }).toList();
  }

  Future<void> refresh() async {
    await loadProducts();
    await loadCategories();
  }
}
