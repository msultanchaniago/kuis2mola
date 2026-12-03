import 'dart:convert';
import 'dart:developer' as developer;

import 'package:http/http.dart' as http;

import '../models/user_model.dart';

/// Service untuk mengambil daftar pengguna dari API publik.
class UserService {
  static const String _usersUrl = 'https://jsonplaceholder.typicode.com/users';

  /// Mengambil daftar [UserModel] menggunakan HTTP GET dan mencatat log prosesnya.
  Future<List<UserModel>> fetchUsers() async {
    try {
      final response = await http.get(Uri.parse(_usersUrl));

      if (response.statusCode == 200) {
        final List<dynamic> decoded = jsonDecode(response.body) as List<dynamic>;
        final users = decoded
            .map((item) => UserModel.fromJson(item as Map<String, dynamic>))
            .toList();
        developer.log(
          'Berhasil mengambil ${users.length} data pengguna dari API.',
          name: 'UserService',
        );
        return users;
      }

      final errorMsg = 'Gagal mengambil data pengguna (HTTP ${response.statusCode})';
      developer.log(errorMsg, name: 'UserService', level: 1000);
      throw Exception(errorMsg);
    } catch (e, stackTrace) {
      developer.log(
        'Terjadi kesalahan saat mengambil data pengguna: $e',
        name: 'UserService',
        error: e,
        stackTrace: stackTrace,
        level: 1000,
      );
      rethrow;
    }
  }
}
