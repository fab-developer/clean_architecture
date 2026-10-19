// presentation/providers/user_provider.dart
import 'package:clean_architecture/domain/entities/user.dart';
import 'package:clean_architecture/domain/usecases/delete_user.dart';
import 'package:clean_architecture/domain/usecases/get_users.dart';
import 'package:flutter/material.dart';

class UserProvider with ChangeNotifier {
  final GetUsers getUsersUseCase;
  final DeleteUser deleteUserUseCase;

  UserProvider(this.getUsersUseCase, this.deleteUserUseCase);

  List<User> _users = [];
  bool _isLoading = false;
  String? _error;

  List<User> get users => _users;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchUsers() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _users = await getUsersUseCase();
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> deleteUser(int id) async {
    try {
      await deleteUserUseCase(id);
      _users.removeWhere((user) => user.id == id);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }
}
