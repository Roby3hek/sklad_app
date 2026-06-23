import '../models/user.dart';
import '../database/database_helper.dart';
import 'interfaces/i_auth_repository.dart';

class AuthRepository implements IAuthRepository {
  final DatabaseHelper _db = DatabaseHelper();
  User? _currentUser;

  @override
  Future<User?> login(String email, String password) async {
    final user = _db.getUserByEmail(email);
    if (user == null || user.passwordHash != password) {
      return null;
    }
    _currentUser = user.copyWith(lastLogin: DateTime.now().toIso8601String());
    _db.updateUser(_currentUser!);
    return _currentUser;
  }

  @override
  Future<User?> register(String name, String email, String password) async {
    final existing = _db.getUserByEmail(email);
    if (existing != null) return null;

    final newUser = User(
      id: 'user_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      email: email,
      passwordHash: password,
      role: 'employee',
    );

    _db.insertUser(newUser);
    _currentUser = newUser;
    return _currentUser;
  }

  @override
  Future<void> logout() async {
    _currentUser = null;
  }

  @override
  Future<User?> getCurrentUser() async {
    return _currentUser;
  }

  @override
  Future<bool> userExists(String email) async {
    return _db.getUserByEmail(email) != null;
  }

  @override
  Future<List<User>> getAllUsers() async {
    return _db.getAllUsers();
  }

  @override
  Future<bool> validatePassword(String email, String password) async {
    final user = _db.getUserByEmail(email);
    return user != null && user.passwordHash == password;
  }

  @override
  Future<void> updateUser(User user) async {
    _db.updateUser(user);
  }
}