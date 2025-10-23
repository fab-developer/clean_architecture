// data/repositories/user_repository_impl.dart
import 'package:clean_architecture/data/entities/user.dart';
import 'package:clean_architecture/data/repositories/user_repository.dart';
import 'package:clean_architecture/domain/data_sources/local/user_local_data_sources.dart';
import 'package:clean_architecture/domain/data_sources/remote/user_remote_data_sources.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource remoteDataSource;
  final UserLocalDataSource localDataSource;

  UserRepositoryImpl(this.remoteDataSource, this.localDataSource);

  @override
  Future<List<User>> getUsers() async {
    try {
      final users = await remoteDataSource.getUsersFromApi();
      await localDataSource.cacheUsers(users);
      return users;
    } catch (_) {
      // fallback to cache
      return await localDataSource.getCachedUsers();
    }
  }

  @override
  Future<void> deleteUser(int id) async {
    try {
      await remoteDataSource.deleteUserFromApi(id);
    } catch (_) {
      // optional: log error but continue local delete
    }
    await localDataSource.deleteUserLocally(id);
  }
}
