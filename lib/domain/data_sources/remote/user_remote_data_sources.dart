// data/datasources/user_remote_datasource.dart
import 'dart:convert';
import 'package:clean_architecture/domain/models/user_model.dart';
import 'package:http/http.dart' as http;

abstract class UserRemoteDataSource {
  Future<List<UserModel>> getUsersFromApi();
  Future<void> deleteUserFromApi(int id);
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final baseUrl = 'https://jsonplaceholder.typicode.com/users';

  @override
  Future<List<UserModel>> getUsersFromApi() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((e) => UserModel.fromJson(e)).toList();
    } else {
      throw Exception('Failed to fetch users');
    }
  }

  @override
  Future<void> deleteUserFromApi(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/$id'));
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('Failed to delete user');
    }
  }
}
