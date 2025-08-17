import 'package:uuid/uuid.dart';

import '../models/user_model.dart';
import '../utils/shared_prefs.dart';
import 'database_service.dart';

class AuthService {
  final DatabaseService _databaseService = DatabaseService.instance;
  final SharedPrefs _sharedPrefs = SharedPrefs();

  Future<User?> signUp(String username, String password) async {
    final existingUser = await _databaseService.getUser(username);
    if (existingUser != null) {
      throw Exception('Username already exists');
    }

    final user = User(
      id: const Uuid().v4(),
      username: username,
      password: password, // In a real app, you should hash the password
    );

    await _databaseService.createUser(user);
    await _sharedPrefs.setLoggedInUser(user.id);
    return user;
  }

  Future<User?> login(String username, String password) async {
    final user = await _databaseService.getUser(username);
    if (user == null) {
      throw Exception('User not found');
    }

    if (user.password != password) {
      throw Exception('Incorrect password');
    }

    await _sharedPrefs.setLoggedInUser(user.id);
    return user;
  }

  Future<void> logout() async {
    await _sharedPrefs.clearLoggedInUser();
  }

  Future<bool> isLoggedIn() async {
    return await _sharedPrefs.getLoggedInUserId() != null;
  }
}