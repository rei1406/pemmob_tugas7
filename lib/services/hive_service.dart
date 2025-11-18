import 'package:hive_flutter/hive_flutter.dart';
import '../models/user_model.dart';

class HiveService {
  static const String _usersBoxName = 'users';
  static const String _currentUserBoxName = 'currentUser';

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(UserModelAdapter());
    await Hive.openBox<UserModel>(_usersBoxName);
    await Hive.openBox(_currentUserBoxName);
  }

  // User operations
  static Future<bool> registerUser(UserModel user) async {
    try {
      final usersBox = Hive.box<UserModel>(_usersBoxName);
      
      // Check if email already exists
      for (var i = 0; i < usersBox.length; i++) {
        final existingUser = usersBox.getAt(i);
        if (existingUser?.email == user.email) {
          return false; // Email already exists
        }
      }

      await usersBox.add(user);
      return true;
    } catch (e) {
      return false;
    }
  }

  static UserModel? loginUser(String email, String password) {
    try {
      final usersBox = Hive.box<UserModel>(_usersBoxName);
      
      for (var i = 0; i < usersBox.length; i++) {
        final user = usersBox.getAt(i);
        if (user?.email == email && user?.password == password) {
          // Save current user
          final currentUserBox = Hive.box(_currentUserBoxName);
          currentUserBox.put('currentUser', user?.toJson());
          return user;
        }
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  static UserModel? getCurrentUser() {
    try {
      final currentUserBox = Hive.box(_currentUserBoxName);
      final userData = currentUserBox.get('currentUser');
      if (userData != null) {
        return UserModel.fromJson(Map<String, dynamic>.from(userData));
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  static Future<void> logout() async {
    try {
      final currentUserBox = Hive.box(_currentUserBoxName);
      await currentUserBox.delete('currentUser');
    } catch (e) {
      // Handle error
    }
  }

  static bool isLoggedIn() {
    return getCurrentUser() != null;
  }
}

