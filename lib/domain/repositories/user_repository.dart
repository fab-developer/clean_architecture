import 'package:clean_architecture/domain/entities/user.dart';

abstract class UserRepository {
  Future<List<User>> getUsers();
  Future<void> deleteUser(int id);
}
