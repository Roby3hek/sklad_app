import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/product_service.dart';

class ProductProvider extends ChangeNotifier {
  final ProductService _productService;
  List<Product> _products = [];
  List<Product> _filteredProducts = [];
  bool _isLoading = false;
  String? _error;
  String _searchQuery = '';
  String? _selectedCategory;

  ProductProvider({required ProductService productService})
      : _productService = productService {
    _loadProducts();
  }

  List<Product> get products => _filteredProducts;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get searchQuery => _searchQuery;
  String? get selectedCategory => _selectedCategory;

  // ЕДИНСТВЕННЫЙ МЕТОД _loadProducts
  Future<void> _loadProducts() async {
    if (_isLoading) return;
    
    print('🔍 ProductProvider: _loadProducts начат');
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _products = await _productService.getAllProducts();
      print('🔍 ProductProvider: получено ${_products.length} товаров');
      _applyFiltersInternal();
    } catch (e) {
      print('❌ ProductProvider: ошибка - $e');
      _error = e.toString();
      _filteredProducts = [];
      notifyListeners();
    } finally {
      _isLoading = false;
      notifyListeners();
      print('🔍 ProductProvider: загрузка завершена');
    }
  }

  void _applyFiltersInternal() {
    _filteredProducts = _products.where((product) {
      final matchesSearch = _searchQuery.isEmpty ||
          product.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          product.description.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          product.article.toLowerCase().contains(_searchQuery.toLowerCase());
      
      final matchesCategory = _selectedCategory == null ||
          product.category == _selectedCategory;
      
      return matchesSearch && matchesCategory;
    }).toList();
  }

  void _applyFilters() {
    _applyFiltersInternal();
    notifyListeners();
  }

  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    _applyFilters();
  }

  void setCategory(String? category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    _applyFilters();
  }

  void clearFilters() {
    if (_searchQuery.isEmpty && _selectedCategory == null) return;
    _searchQuery = '';
    _selectedCategory = null;
    _applyFilters();
  }

  // МЕТОД addProduct - добавляем
  Future<void> addProduct(Product product) async {
    try {
      await _productService.addProduct(product);
      await _loadProducts();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  Future<bool> takeProduct(String productId, String userId) async {
    try {
      await _productService.takeProduct(productId, userId);
      await _loadProducts();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> returnProduct(String productId) async {
    try {
      await _productService.returnProduct(productId);
      await _loadProducts();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Product? getProductById(String id) {
    try {
      return _products.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<void> refresh() async {
    await _loadProducts();
  }

  @override
  void dispose() {
    super.dispose();
  }
}