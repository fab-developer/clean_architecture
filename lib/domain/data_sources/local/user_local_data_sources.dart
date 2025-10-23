// data/datasources/user_local_datasource.dart
import 'package:clean_architecture/domain/models/user_model.dart';
import 'package:hive/hive.dart';

abstract class UserLocalDataSource {
  Future<void> cacheUsers(List<UserModel> users);
  Future<List<UserModel>> getCachedUsers();
  Future<void> deleteUserLocally(int id);
}

class UserLocalDataSourceImpl implements UserLocalDataSource {
  final Box box;
  UserLocalDataSourceImpl(this.box);

  @override
  Future<void> cacheUsers(List<UserModel> users) async {
    await box.put('users', users.map((u) => u.toJson()).toList());
  }

  @override
  Future<List<UserModel>> getCachedUsers() async {
    final data = box.get('users', defaultValue: []);
    return (data as List)
        .map((json) => UserModel.fromJson(Map<String, dynamic>.from(json)))
        .toList();
  }

  @override
  Future<void> deleteUserLocally(int id) async {
    final users = await getCachedUsers();
    final updated = users.where((u) => u.id != id).toList();
    await cacheUsers(updated);
  }
}
