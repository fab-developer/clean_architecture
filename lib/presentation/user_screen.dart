// presentation/screens/user_screen.dart
import 'package:clean_architecture/presentation/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class UserScreen extends StatelessWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<UserProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Users')),
      body: Center(
        child: provider.isLoading
            ? const CircularProgressIndicator()
            : provider.error != null
            ? Text('Error: ${provider.error}')
            : ListView.builder(
                itemCount: provider.users.length,
                itemBuilder: (context, index) {
                  final user = provider.users[index];
                  return ListTile(
                    title: Text(user.name),
                    subtitle: Text(user.email),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => provider.deleteUser(user.id),
                    ),
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => provider.fetchUsers(),
        child: const Icon(Icons.download),
      ),
    );
  }
}
