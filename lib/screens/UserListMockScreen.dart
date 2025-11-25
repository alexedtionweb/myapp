import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../main.dart';

class MockUser {
  final int id;
  final String name;
  final String description;

  MockUser(this.id, this.name, this.description);
}

final List<MockUser> mockUsers = [
  MockUser(1, 'Flutter User 1 (Mock)', 'Rosana Soares'),
  MockUser(2, 'Flutter User 2 (Mock)', 'Kellen Almeida'),
  MockUser(3, 'Flutter User 3 (Mock)', 'Alexandre Farias'),
  MockUser(4, 'Flutter User 4 (Mock)', 'Carlos Augusto'),
  MockUser(5, 'Flutter User 5 (Mock)', 'Rose Soares'),
  MockUser(6, 'Flutter User 6 (Mock)', 'Luma Soares'),
  MockUser(7, 'Flutter User 7 (Mock)', 'Milla Soares'),
  MockUser(8, 'Flutter User 8 (Mock)', 'Sammy Soares'),
  MockUser(9, 'Flutter User 9 (Mock)', 'Debugging de UI'),
  MockUser(10, 'Flutter User 10 (Mock)', 'Análise de Desempenho'),
  MockUser(11, 'Flutter User 11 (Mock)', 'Criação de Animações'),
  MockUser(12, 'Flutter User 12 (Mock)', 'Testes de Unidade'),
  MockUser(13, 'Flutter User 13 (Mock)', 'Flutter Web Deployment'),
  MockUser(13, 'Flutter User Professor 14 (Mock)', 'Flutter Web Deployment'),
];

class UserListMockScreen extends StatefulWidget {
  const UserListMockScreen({super.key});

  @override
  _UserListMockScreenState createState() => _UserListMockScreenState();
}

class _UserListMockScreenState extends State<UserListMockScreen> {
  String _searchText = '';

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final filteredUsers = mockUsers.where((user) {
      return user.name.toLowerCase().contains(_searchText.toLowerCase()) ||
          user.description.toLowerCase().contains(_searchText.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Usuários'),
        actions: [
          IconButton(
            icon: Icon(
              themeProvider.themeMode == ThemeMode.dark
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
            onPressed: () => themeProvider.toggleTheme(),
            tooltip: 'Toggle Theme',
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: TextField(
              onChanged: (text) {
                setState(() {
                  _searchText = text;
                });
              },
              decoration: InputDecoration(
                hintText: 'Buscar usuário...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Theme.of(context).colorScheme.surface,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredUsers.length,
              itemBuilder: (context, index) {
                final user = filteredUsers[index];
                final avatarUrl =
                    'https://picsum.photos/100/100?seed=${user.id}';

                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  leading: CircleAvatar(
                    radius: 25,
                    backgroundImage: NetworkImage(avatarUrl),
                    backgroundColor: Colors.blueGrey,
                  ),
                  title: Text(
                    user.name,
                    style: Theme.of(
                      context,
                    ).textTheme.titleLarge?.copyWith(fontSize: 16),
                  ),
                  subtitle: Text(
                    user.description,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Usuário selecionado: ${user.name}'),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
