import 'package:product_catalog_app/core/network/dio_client.dart';
import 'package:product_catalog_app/data/models/product.dart';

class ProductRepository {
  final DioClient _dioClient;

  ProductRepository(this._dioClient);

  Future<List<Product>> getProducts({int? limit}) async {
    try {
      final response = await _dioClient.get(
        '/products',
        queryParameters: limit != null ? {'limit': limit} : null,
      );
      
      final List<dynamic> data = response.data;
      return data.map((json) => Product.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to load products: ${e.toString()}');
    }
  }

  Future<Product> getProductById(int id) async {
    try {
      final response = await _dioClient.get('/products/$id');
      return Product.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to load product: ${e.toString()}');
    }
  }

  Future<List<String>> getCategories() async {
    try {
      final response = await _dioClient.get('/products/categories');
      return List<String>.from(response.data);
    } catch (e) {
      throw Exception('Failed to load categories: ${e.toString()}');
    }
  }

  Future<List<Product>> getProductsByCategory(String category) async {
    try {
      final response = await _dioClient.get('/products/category/$category');
      final List<dynamic> data = response.data;
      return data.map((json) => Product.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to load products by category: ${e.toString()}');
    }
  }
}
