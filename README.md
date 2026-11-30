# Escolinha de Esportes

'Projetinho da Escolinha pro Lilvil_ValdoG'

## Integrantes da Dupla
- Gabriel Silva de Aquiono
- Carlos Emanuel

## Tema do Projeto
Sistema de gestão para uma **Escolinha de Esportes**, desenvolvido em Flutter e Dart para a disciplina de Tecnologias para Desenvolvimento de Software II (3º TI — IFF Campus Bom Jesus do Itabapoana). O projeto adapta as classes criadas em Java no 3º bimestre (`Aluno`, `Professor`, `Plano` — com as subclasses `Mensal`, `Trimestral` e `Anual` — e `Mensalidade`).

- **Funcionalidades da E1:** Modelagem das classes em `lib/models/` com encapsulamento (`_`), getters, null safety (`?` e `??`), polimorfismo no cálculo de valores (`calcularValorFinal()`) e exibição inicial dos 5 alunos matriculados na tela usando `ListView.builder`, `Card` e `ListTile`.
- **Funcionalidades da E2:**
  - **Cadastro (`StatefulWidget` e `setState`):** Formulário com campos `TextField` (`TextEditingController`) e seletores (`DropdownButton`) para cadastrar novos alunos e atualizar a lista na hora.
  - **Listagem e remoção:** Exibição dinâmica dos alunos com opção de exclusão imediata.
  - **Navegação (`TelaDetalhes`):** Segunda tela aberta com `Navigator.push` recebendo o objeto `Aluno` e a lista de professores, permitindo alterar o professor, aplicar desconto de irmão (10%) e registrar o pagamento da mensalidade, atualizando a tela inicial ao voltar.
  - **Persistência (`shared_preferences`):** Salvamento e carregamento automático dos dados em JSON (`toMap`, `fromMap`, `jsonEncode` e `jsonDecode`), mantendo cadastros, alterações e exclusões após recarregar o aplicativo.

## Extras Implementados (O que fazem e no que a IA ajudou)

1. **Validação de formulário com mensagem de erro (`SnackBar`)**
   - **O que faz:** Impede o cadastro caso o nome do aluno ou do responsável esteja vazio ou se o CPF informado tiver menos de 11 dígitos, exibindo um aviso rápido na parte inferior da tela.
   - **No que a IA ajudou:** Auxiliou na estruturação das condições de validação com `.trim().isEmpty` e `.length` antes do `setState`, além de revisar o uso correto do `ScaffoldMessenger.of(context).showSnackBar(...)`.

2. **Confirmação antes de excluir (`AlertDialog`)**
   - **O que faz:** Ao clicar no ícone de lixeira de um aluno, abre uma caixa de diálogo perguntando se o usuário realmente deseja excluir o registro, retornando `true` ou `false` via `Navigator.pop`.
   - **No que a IA ajudou:** Ajudou a entender o funcionamento assíncrono (`async`/`await`) do `showDialog<bool>` e como tratar o retorno nulo caso o usuário clique fora da janela.

3. **Resumo financeiro e quantitativo no topo**
   - **O que faz:** Exibe uma barra fixa acima do formulário mostrando em tempo real o total de alunos matriculados e a soma da receita mensal da escolinha (considerando descontos aplicados).
   - **No que a IA ajudou:** Apoiou na criação do getter `_somaMensalidades` para percorrer a lista de alunos e somar os valores atualizados das mensalidades.

4. **Ícones dinâmicos por modalidade**
   - **O que faz:** Exibe um ícone diferente em cada `Card` de acordo com a especialidade do professor vinculado ao aluno (futebol, natação ou esporte geral).
   - **No que a IA ajudou:** Sugeriu a organização de uma função auxiliar (`_iconePorModalidade`) que recebe a especialidade anulável (`String?`) e retorna o `IconData` correspondente.

5. **Tema e cores próprios (`ThemeData`)**
   - **O que faz:** Personaliza toda a identidade visual do aplicativo com fundo preto, cabeçalho e botões em vermelho e textos em branco.
   - **No que a IA ajudou:** Orientou na configuração do `ThemeData.dark().copyWith(...)` no `MaterialApp` para manter o contraste adequado entre textos, campos de formulário e cartões.

6. **Declaração de Uso de Inteligência Artificial**
A Inteligência Artificial foi utilizada como ferramenta de apoio ao estudo e desenvolvimento durante as etapas E1 e E2 para tirar dúvidas sobre a sintaxe da linguagem Dart (null safety, encapsulamento, construtores nomeados e serialização com toMap/fromMap), compreender o gerenciamento de estado no Flutter (StatefulWidget, setState, Navigator e shared_preferences) e revisar erros de compilação. Todo o código foi testado, adaptado e compreendido pela dupla para a apresentação do projeto.

## Como Rodar o App
1. Certifique-se de ter o Flutter SDK instalado e configurado no computador.
2. Abra o terminal na pasta raiz do projeto e execute:
   ```bash
   flutter pub get
   flutter run -d chrome
