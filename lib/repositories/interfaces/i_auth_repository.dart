import '../../models/user.dart';

abstract class IAuthRepository {
  Future<User?> login(String email, String password);
  Future<User?> register(String name, String email, String password);
  Future<void> logout();
  Future<User?> getCurrentUser();
  Future<bool> userExists(String email);
  Future<List<User>> getAllUsers();
  Future<void> updateUser(User user);
  Future<bool> validatePassword(String email, String password);
}