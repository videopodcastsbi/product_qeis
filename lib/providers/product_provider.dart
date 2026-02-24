import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:uuid/uuid.dart';
import '../models/product.dart';
import '../config/env.dart';

class ProductProvider with ChangeNotifier {
  List<Product> _products = [];
  bool _isLoading = false;
  String _searchQuery = "";
  String? _authToken;

  void updateToken(String? token) {
    _authToken = token;
  }

  List<Product> get products => _products;
  bool get isLoading => _isLoading;
  String get searchQuery => _searchQuery;

  List<Product> get filteredProducts {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) {
      return _products;
    }
    return _products.where((p) {
      return p.name.toLowerCase().contains(query) ||
          p.category.toLowerCase().contains(query) ||
          p.description.toLowerCase().contains(query);
    }).toList();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void clearSearchQuery() {
    _searchQuery = "";
    notifyListeners();
  }

  String get nextId => const Uuid().v4();

  Future<void> fetchProducts() async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await http.get(Uri.parse('${Env.baseUrl}/products'));
      if (response.statusCode == 200) {
        final dynamic data = json.decode(response.body);
        List<dynamic> productList = [];

        if (data is List) {
          productList = data;
        } else if (data is Map && data['data'] != null) {
          productList = data['data'];
        }

        _products = productList.map((json) => Product.fromJson(json)).toList();
      }
    } catch (e) {
      debugPrint('Error fetching products: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> addProduct(Product product) async {
    try {
      final response = await http.post(
        Uri.parse('${Env.baseUrl}/products'),
        headers: {
          'Content-Type': 'application/json',
          if (_authToken != null) 'Authorization': 'Bearer $_authToken',
        },
        body: json.encode(product.toJson()),
      );
      if (response.statusCode == 201 || response.statusCode == 200) {
        await fetchProducts();
        return true;
      }
    } catch (e) {
      debugPrint('Error adding product: $e');
    }
    return false;
  }

  Future<bool> updateProduct(Product product) async {
    try {
      final response = await http.put(
        Uri.parse('${Env.baseUrl}/products/${product.id}'),
        headers: {
          'Content-Type': 'application/json',
          if (_authToken != null) 'Authorization': 'Bearer $_authToken',
        },
        body: json.encode(product.toJson()),
      );
      if (response.statusCode == 200) {
        await fetchProducts();
        return true;
      }
    } catch (e) {
      debugPrint('Error updating product: $e');
    }
    return false;
  }

  Future<bool> deleteProduct(String id) async {
    try {
      final response = await http.delete(
        Uri.parse('${Env.baseUrl}/products/$id'),
        headers: {
          if (_authToken != null) 'Authorization': 'Bearer $_authToken',
        },
      );
      if (response.statusCode == 200) {
        await fetchProducts();
        return true;
      }
    } catch (e) {
      debugPrint('Error deleting product: $e');
    }
    return false;
  }
}
