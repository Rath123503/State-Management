import 'package:flutter/material.dart';
import '../models/user.dart';

class UserProvider with ChangeNotifier {
  // Private list of users
  List<User> _users = [];
  
  // Getter for users (read-only)
  List<User> get users => List.unmodifiable(_users);
  
  // Get active users
  List<User> get activeUsers => _users.where((user) => user.isActive).toList();
  
  // Get user count
  int get userCount => _users.length;
  
  // Check if any users exist
  bool get hasUsers => _users.isNotEmpty;

  // Add a new user
  void addUser(User user) {
    _users.add(user);
    notifyListeners();
  }

  // Update an existing user
  void updateUser(String userId, User updatedUser) {
    final index = _users.indexWhere((user) => user.id == userId);
    if (index != -1) {
      _users[index] = updatedUser;
      notifyListeners();
    }
  }

  // Delete a user
  void deleteUser(String userId) {
    _users.removeWhere((user) => user.id == userId);
    notifyListeners();
  }

  // Toggle user active status
  void toggleUserStatus(String userId) {
    final index = _users.indexWhere((user) => user.id == userId);
    if (index != -1) {
      final user = _users[index];
      _users[index] = user.copyWith(isActive: !user.isActive);
      notifyListeners();
    }
  }

  // Get user by ID
  User? getUserById(String userId) {
    try {
      return _users.firstWhere((user) => user.id == userId);
    } catch (e) {
      return null;
    }
  }

  // Clear all users
  void clearAllUsers() {
    _users.clear();
    notifyListeners();
  }

  // Load sample users (for demo purposes)
  void loadSampleUsers() {
    _users = [
      User(
        id: '1',
        name: 'John Doe',
        email: 'john@example.com',
        age: 30,
        isActive: true,
      ),
      User(
        id: '2',
        name: 'Jane Smith',
        email: 'jane@example.com',
        age: 25,
        isActive: true,
      ),
      User(
        id: '3',
        name: 'Bob Johnson',
        email: 'bob@example.com',
        age: 35,
        isActive: false,
      ),
    ];
    notifyListeners();
  }
}