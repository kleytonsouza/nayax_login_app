# nayax_login_app

Aplicação Flutter desenvolvida para autenticação e consulta de produtos utilizando a API [DummyJSON](https://dummyjson.com/).

## Funcionalidades

- Login com validação dos campos de usuário e senha.
- Menu lateral com informações do usuário retornadas no login.
- Listagem de produtos com imagem, título e preço, ordenada por título.
- Paginação ao rolar a lista e filtro por categoria.
- Tela de detalhes com imagem, título e preço do produto.
- Saída simulada, sem chamada a um endpoint de logout.

## Decisões Técnicas

### Arquitetura

Estrutura enxuta seguindo o padrão [MVVM](https://docs.flutter.dev/app-architecture/guide), separando Views, ViewModels e uma camada de dados para acesso externo.

* **`ui/`**: organizada por funcionalidade, com as telas e o gerenciamento de seu estado.
* **`data/`**: contém modelos, repositórios e serviços. As abstrações permitem separar o acesso aos dados da interface e facilitar os testes.

### Consumo de API (`http` vs `dio`)

Foram avaliados os packages **[dio](https://pub.dev/packages/dio)** e **[http](https://pub.dev/packages/http)**.

Optou-se pelo package **`http`**, mantido pela equipe do Dart, por sua simplicidade e por atender às requisições necessárias ao projeto sem adicionar funcionalidades que não eram necessárias.

### Gerenciador de estado e injeção de dependência

O **[Provider](https://pub.dev/packages/provider)** foi escolhido por disponibilizar as dependências e, junto com `ChangeNotifier`, gerenciar o estado das telas com pouco código, atendendo ao escopo do projeto.

### Gerenciador de Rotas

Optei pelo [Navigator](https://docs.flutter.dev/cookbook/navigation/navigation-basics) nativo do Flutter por atender ao fluxo do aplicativo sem adicionar pacotes externos como o [go_router](https://pub.dev/packages/go_router).

## Como executar o código

1. **Baixe o código:**
   ```bash
   git clone https://github.com/kleytonsouza/nayax_login_app
   cd nayax_login_app
   ```

2. **Ambiente Flutter:** instale e configure o Flutter e as ferramentas Android. Foi utilizada a versão `3.50.2` do Flutter, com Dart `3.14.2`. Execute `flutter doctor` para verificar o ambiente.

3. **Instale as dependências:**
   ```bash
   flutter pub get
   ```

4. **Escolha um emulador ou dispositivo físico.**

5. **Execute o app:**
   ```bash
   flutter run
   ```

Para o login, use `emilys` como usuário e `emilyspass` como senha. É necessário acesso à internet para consultar a API.

## Testes

Para executar os testes automatizados:

```bash
flutter test
```

Os testes atuais usam repositórios simulados para verificar a validação e o fluxo de login, o drawer, a saída e o tratamento de erro inesperado no login. Eles não fazem chamadas à API real.
