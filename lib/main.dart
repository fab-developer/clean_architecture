// main.dart
import 'package:clean_architecture/data/usecases/delete_user.dart';
import 'package:clean_architecture/data/usecases/get_users.dart';
import 'package:clean_architecture/domain/data_sources/local/user_local_data_sources.dart';
import 'package:clean_architecture/domain/data_sources/remote/user_remote_data_sources.dart';
import 'package:clean_architecture/domain/repositories/user_repository_impl.dart';
import 'package:clean_architecture/presentation/user_provider.dart';
import 'package:clean_architecture/presentation/user_screen.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart'
    show MultiProvider, ChangeNotifierProvider;
//

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  final box = await Hive.openBox('userBox');

  final localDataSource = UserLocalDataSourceImpl(box);
  final remoteDataSource = UserRemoteDataSourceImpl();
  final repository = UserRepositoryImpl(remoteDataSource, localDataSource);
  final getUsers = GetUsers(repository);
  final deleteUser = DeleteUser(repository);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => UserProvider(getUsers, deleteUser),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clean Arch + Provider + Hive',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const UserScreen(),
    );
  }
}
