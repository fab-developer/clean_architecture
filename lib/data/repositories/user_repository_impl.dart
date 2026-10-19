import 'package:clean_architecture/data/datasources/local/user_local_data_sources.dart';
import 'package:clean_architecture/data/datasources/remote/user_remote_data_sources.dart';
import 'package:clean_architecture/data/models/user_model.dart';
import 'package:clean_architecture/domain/entities/user.dart';
import 'package:clean_architecture/domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource remoteDataSource;
  final UserLocalDataSource localDataSource;

  UserRepositoryImpl(this.remoteDataSource, this.localDataSource);

  @override
  Future<List<User>> getUsers() async {
    try {
      final models = await remoteDataSource.getUsersFromApi();
      await localDataSource.cacheUsers(models);
      return models.map((model) => model.toEntity()).toList();
    } catch (_) {
      final models = await localDataSource.getCachedUsers();
      return models.map((model) => model.toEntity()).toList();
    }
  }

  @override
  Future<void> deleteUser(int id) async {
    try {
      await remoteDataSource.deleteUserFromApi(id);
    } catch (_) {
      // Continue with the local delete when the remote request fails.
    }
    await localDataSource.deleteUserLocally(id);
  }
}
