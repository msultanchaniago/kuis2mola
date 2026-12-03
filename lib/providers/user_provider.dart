import 'package:flutter/material.dart';

import '../models/user_model.dart';
import '../services/user_service.dart';

/// Representasi state pengambilan data pengguna.
enum UserState { loading, loaded, error }

/// Provider untuk mengelola state dan daftar pengguna.
class UserProvider extends ChangeNotifier {
  final UserService _userService;

  UserProvider({UserService? userService})
      : _userService = userService ?? UserService();

  UserState _state = UserState.loading;
  List<UserModel> _users = [];
  String _errorMessage = '';

  UserState get state => _state;
  List<UserModel> get users => _users;
  String get errorMessage => _errorMessage;

  /// Mengambil data pengguna dari [UserService] dan memperbarui state UI.
  Future<void> fetchUsers() async {
    _state = UserState.loading;
    _errorMessage = '';
    notifyListeners();

    try {
      _users = await _userService.fetchUsers();
      _state = UserState.loaded;
    } catch (e) {
      _errorMessage = e.toString();
      _state = UserState.error;
    }

    notifyListeners();
  }
}
