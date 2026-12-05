# nayax_login_app
Aplicação Flutter desenvolvida com duas principais funcionalidades: realizar login e consumir uma API para autenticação.

## Decisões Técnicas

### Arquitetura
Estrutura enxuta seguindo o padrão [MVVM](https://docs.flutter.dev/app-architecture/guide) (separando Views, ChangeNotifier como ViewModel e uma camada de Service para a API).
* **`ui/`**: Organizada por funcionalidade (`login` e `home`), contendo as Views e suas respectivas ViewModels (`ChangeNotifier`).
* **`data/`**: Totalmente desacoplada da interface por meio de abstrações

### Consumo de API (`http` vs `dio`)
Foram avaliadas as principais maneiras de acessar uma API utilizando Flutter, elencando os packages **[dio](https://pub.dev/packages/dio)** e **[http](https://pub.dev/packages/http)**.

Optou-se pelo package **`http`** por ser mais simples e atender à demanda sem adicionar complexidade desnecessária.\
 A implementação foi baseada [neste artigo da Codecademy](https://www.codecademy.com/article/rest-api-in-flutter).

### Gerenciador de estado e injeção de dependência
Como já usei o MobX e o BLoC, e o Provider é mais recomendado para apps simples ou médios (além de resolver tanto o estado quanto a injeção de dependências com pouco código), ele foi o escolhido.

### Gerenciador de Rotas
Optei pelo [Navigator](https://docs.flutter.dev/cookbook/navigation/navigation-basics) nativo do Flutter por ser um fluxo simples (login e tela principal), evitando adicionar pacotes externos desnecessários como o [go_router](https://pub.dev/packages/go_router) para uma navegação direta.

## Como executar o código

1. **Baixe o código:**
   ```bash
   git clone https://github.com/kleytonsouza/nayax_login_app
   ```

2. **Ambiente Flutter:**
   Instale o Flutter (aqui foi usada a versão `3.50.2`, onde os minors `.1` e `.2` são patches de correções).

3. **Instale os plugins/dependências:**
   ```bash
   flutter pub get
   ```

4. **Escolha o emulador ou dispositivo físico.**

5. **Execute o app:**
   ```bash
   flutter run
   ```
   *(Obs.: Se você não selecionou o device antes, ao rodar o comando `flutter run`, será solicitado que selecione um dispositivo Android).*

## Além do escopo inicial

* **Persistência de sessão e login com biometria:** Melhoria planejada para armazenar o token de sessão de forma segura (`flutter_secure_storage`), utilizando a biometria nativa para destravar o acesso local e validar a sessão na API em segundo plano (feature que já implementei em produção no app *Positivo Casa Inteligente*).
* **Testes automatizados:** Implementação de testes com CI integrado (experiência aplicada recentemente na última matéria da pós-graduação que estou cursando).

