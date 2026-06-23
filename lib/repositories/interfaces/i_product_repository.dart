import '../../models/product.dart';

abstract class IProductRepository {
  // Базовые методы
  Future<List<Product>> getAllProducts();
  Future<Product?> getProductById(String id);
  Future<List<Product>> getProductsByCategory(String category);
  Future<List<Product>> searchProducts(String query);
  
  // CRUD операции
  Future<void> addProduct(Product product);
  Future<void> updateProduct(Product product);
  Future<void> deleteProduct(String id);
  
  // Специальные методы
  Future<void> takeProduct(String productId, String userId);
  Future<void> returnProduct(String productId);
  Future<List<Product>> getTakenProducts();
  Future<List<Product>> getAvailableProducts();
  
  // Дополнительные методы
  Future<Product?> findProductByArticle(String article);
}