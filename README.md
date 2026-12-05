# nayax_login_app

Aplicação Flutter desenvolvida com duas principais funcionalidades: realizar login e consumir uma API para autenticação.

## Decisões Técnicas

### Consumo de API (`http` vs `dio`)
Foram avaliadas as principais maneiras de acessar uma API utilizando Flutter, elencando os packages **dio** e **http**.

Optou-se pelo package **`http`** por ser mais simples e atender à demanda sem adicionar complexidade desnecessária. A implementação foi baseada [neste artigo da Codecademy](https://codecademy.com).

## Como executar o código

1. **Baixe o código:**
   ```bash
   git clone <endereço-do-projeto-no-git>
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

## Além do escopo inicial

## Além do escopo inicial

* **Persistência de sessão e login com biometria:** Melhoria planejada para armazenar o token de sessão de forma segura (`flutter_secure_storage`), utilizando a biometria nativa (`local_auth`) para destravar o acesso local e validar/renovar a sessão na API em segundo plano (feature que já implementei em produção no app *Positivo Casa Inteligente*).
* **Testes automatizados:** Implementação de testes com CI integrado (experiência aplicada recentemente na última matéria da pós-graduação que estou cursando).



