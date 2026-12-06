import 'package:material_ui/material_ui.dart';
import 'package:nayax_login_app/ui/login/login_view.dart';
import 'package:nayax_login_app/ui/login/login_view_model.dart';
import 'package:provider/provider.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.read<LoginViewModel>().user;
    if (user == null) return const LoginView();
    final username = user.username.isEmpty
        ? 'Usuário'
        : '${user.username[0].toUpperCase()}${user.username.substring(1).toLowerCase()}';
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
      ), // Mostra o ícone de menu automaticamente
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Menu',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.info),
                      SizedBox(width: 8),
                      const Flexible(
                        child: Text(
                          'Informações:',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Detalhes do usuário...'),
                      const SizedBox(height: 8),
                      Text('Nome de Usuário: ${user.username}'),
                      Text('Primeiro nome: ${user.firstName}'),
                      Text('Sobrenome: ${user.lastName}'),
                      Text('Email: ${user.email}'),
                      Text(
                        'Gênero: ${user.gender?.name ?? 'Gênero não especificado'}',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF00FF00), Color(0xFF0000FF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    'Olá, $username, bem-vindo(a)!',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 24, color: Colors.white),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                    child: user.imageUrl == null
                        ? const Icon(Icons.account_circle, size: 150)
                        : Image.network(
                            user.imageUrl!,
                            errorBuilder: (context, error, stackTrace) =>
                                const Icon(Icons.account_circle, size: 150),
                          ),
                ),
                SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    context.read<LoginViewModel>().logout();

                    // 2. Volta para o login e apaga todo o histórico de navegação anterior
                    Navigator.of(context)
                        .pushNamedAndRemoveUntil('/login', (route) => false);
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: const Text(
                      'Sair',
                      style: TextStyle(color: Colors.red, fontSize: 20),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
