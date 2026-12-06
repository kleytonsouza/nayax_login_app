import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nayax_login_app/data/models/user_model.dart';
import 'package:nayax_login_app/data/models/product_model.dart';
import 'package:nayax_login_app/data/repositories/auth_repository.dart';
import 'package:nayax_login_app/data/repositories/product_repository.dart';
import 'package:nayax_login_app/main.dart';
import 'package:nayax_login_app/ui/login/login_view_model.dart';
import 'package:nayax_login_app/ui/products/products_view_model.dart';
import 'package:provider/provider.dart';

class FakeAuthRepository implements AuthRepository {
  bool fail = false;

  @override
  Future<User> login({
    required String username,
    required String password,
  }) async {
    if (fail) throw FormatException('Resposta inválida');
    return User(
      id: 1,
      username: username,
      email: 'teste@example.com',
      firstName: 'Teste',
      lastName: 'Usuário',
      refreshToken: 'refresh',
      accessToken: 'access',
    );
  }

  @override
  Future<void> logout({required String accessToken}) async {}
}

class FakeProductRepository implements ProductRepository {
  @override
  Future<List<Product>> getProducts({
    required int skip,
    required int limit,
    String? category,
  }) async => [];

  @override
  Future<List<String>> getCategories() async => [];
}

void main() {
  testWidgets('Valida os campos e acessa a home após login', (tester) async {
    final repository = FakeAuthRepository();
    final viewModel = LoginViewModel(repository);
    final productsViewModel = ProductsViewModel(FakeProductRepository());
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<AuthRepository>.value(value: repository),
          ChangeNotifierProvider<LoginViewModel>.value(value: viewModel),
          ChangeNotifierProvider<ProductsViewModel>.value(
            value: productsViewModel,
          ),
        ],
        child: const MyApp(),
      ),
    );
    addTearDown(viewModel.dispose);
    addTearDown(productsViewModel.dispose);
    await tester.tap(find.text('Entrar'));
    await tester.pump();
    expect(find.text('Informe o usuário'), findsOneWidget);
    expect(find.text('Informe a senha'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField).at(0), 'teste');
    await tester.enterText(find.byType(TextFormField).at(1), 'senha');
    await tester.tap(find.text('Entrar'));
    await tester.pumpAndSettle();
    expect(find.text('Olá, Teste, bem-vindo(a)!'), findsOneWidget);
    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    expect(find.text('Nome de Usuário: teste'), findsOneWidget);
    await tester.tapAt(const Offset(790, 300));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sair'));
    await tester.pumpAndSettle();
    expect(find.text('Entrar'), findsOneWidget);
  });

  test('Erro inesperado encerra carregamento e informa o usuário', () async {
    final repository = FakeAuthRepository()..fail = true;
    final viewModel = LoginViewModel(repository);
    expect(await viewModel.login(username: 'teste', password: 'senha'), isNull);
    expect(viewModel.isLoading, isFalse);
    expect(viewModel.errorMessage, isNotNull);
    viewModel.dispose();
  });
}
