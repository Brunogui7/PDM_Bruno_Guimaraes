# Atividade Dart - Sistema de Gerenciamento de Livros

## Nome do estudante e RA
Bruno Guimaraes  
23372924-2

## Descrição do sistema
Este projeto consiste em um sistema de gerenciamento de livros desenvolvido em Dart para execução no terminal.

O sistema permite realizar operações básicas de CRUD (Create, Read, Update, Delete), ou seja:

- cadastrar um livro
- listar todos os livros cadastrados
- atualizar informações de um livro
- remover um livro

O programa foi desenvolvido utilizando conceitos de Programação Orientada a Objetos, como classes, atributos, métodos, construtores e listas para armazenamento dos objetos.

## Explicação das classes utilizadas

### Classe Livro
A classe `Livro` representa um livro da biblioteca.

#### Atributos:
- `id`: identificador do livro
- `titulo`: título do livro
- `autor`: autor do livro
- `anoPublicacao`: ano de publicação do livro

#### Método:
- `exibirDados()`: exibe as informações do livro no terminal

#### Construtor:
O construtor da classe `Livro` é utilizado para criar um objeto com seus dados iniciais.

### Classe Biblioteca
A classe `Biblioteca` é responsável por armazenar e gerenciar os livros cadastrados.

#### Atributo:
- `livros`: lista que armazena os objetos do tipo `Livro`

#### Métodos:
- `cadastrarLivro(Livro livro)`: cadastra um novo livro
- `listarLivros()`: lista todos os livros cadastrados
- `buscarLivroPorId(String id)`: procura um livro pelo ID
- `atualizarLivro(String id)`: atualiza as informações de um livro
- `removerLivro(String id)`: remove um livro da lista

## Instruções para execução
1. Abra o terminal na pasta onde está salvo o arquivo `main.dart`.
2. Execute o seguinte comando:

```bash
dart run main.dart
```

### Menu inicial

```text
=== SISTEMA DE BIBLIOTECA ===
1 - Cadastrar livro
2 - Listar livros
3 - Atualizar livro
4 - Remover livro
5 - Sair
```

### Exemplo de cadastro

```text
Escolha uma opção: 1

=== CADASTRAR LIVRO ===
Digite o ID do livro: 01
Digite o título do livro: PDM
Digite o autor do livro: Joao
Digite o ano de publicação: 2026

Livro cadastrado com sucesso!
```

### Exemplo de listagem

```text
Escolha uma opção: 2

=== LIVROS CADASTRADOS ===
ID: 01
Título: PDM
Autor: Joao
Ano de publicação: 2026
-----------------------------
```

### Exemplo de atualização

```text
Escolha uma opção: 3

Digite o ID do livro que deseja atualizar: 01

=== ATUALIZAR LIVRO ===
Novo título (PDM): Programacao de dispositivos moveis
Novo autor (Joao): Joao professor
Novo ano de publicação (2026): 2027

Livro atualizado com sucesso!
```

### Exemplo de remoção

```text
Escolha uma opção: 4

Digite o ID do livro que deseja remover: 01

Livro removido com sucesso!
```

### Exemplo de saída (sair do sistema)

```text
Escolha uma opção: 5

Encerrando o sistema...
```