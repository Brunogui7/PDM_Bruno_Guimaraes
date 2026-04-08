import 'dart:io';

class Livro {
  String id;
  String titulo;
  String autor;
  int anoPublicacao;

  Livro({
    required this.id,
    required this.titulo,
    required this.autor,
    required this.anoPublicacao,
  });

  void exibirDados() {
    print('ID: $id');
    print('Título: $titulo');
    print('Autor: $autor');
    print('Ano de publicação: $anoPublicacao');
    print('-----------------------------');
  }
}

class Biblioteca {
  List<Livro> livros = [];

  void cadastrarLivro(Livro livro) {
    for (var item in livros) {
      if (item.id == livro.id) {
        print('\nErro: já existe um livro com esse ID.\n');
        return;
      }
    }

    livros.add(livro);
    print('\nLivro cadastrado com sucesso!\n');
  }

  void listarLivros() {
    if (livros.isEmpty) {
      print('\nNenhum livro cadastrado.\n');
      return;
    }

    print('\n=== LIVROS CADASTRADOS ===');
    for (var livro in livros) {
      livro.exibirDados();
    }
  }

  Livro? buscarLivroPorId(String id) {
    for (var livro in livros) {
      if (livro.id == id) {
        return livro;
      }
    }
    return null;
  }

  void atualizarLivro(String id) {
    Livro? livro = buscarLivroPorId(id);

    if (livro == null) {
      print('\nLivro não encontrado.\n');
      return;
    }

    print('\n=== ATUALIZAR LIVRO ===');

    stdout.write('Novo título (${livro.titulo}): ');
    String? novoTitulo = stdin.readLineSync();

    stdout.write('Novo autor (${livro.autor}): ');
    String? novoAutor = stdin.readLineSync();

    stdout.write('Novo ano de publicação (${livro.anoPublicacao}): ');
    String? novoAno = stdin.readLineSync();

    if (novoTitulo != null && novoTitulo.trim().isNotEmpty) {
      livro.titulo = novoTitulo.trim();
    }

    if (novoAutor != null && novoAutor.trim().isNotEmpty) {
      livro.autor = novoAutor.trim();
    }

    if (novoAno != null && novoAno.trim().isNotEmpty) {
      int? anoConvertido = int.tryParse(novoAno);
      if (anoConvertido != null) {
        livro.anoPublicacao = anoConvertido;
      } else {
        print('Ano inválido. O valor anterior foi mantido.');
      }
    }

    print('\nLivro atualizado com sucesso!\n');
  }

  void removerLivro(String id) {
    Livro? livro = buscarLivroPorId(id);

    if (livro == null) {
      print('\nLivro não encontrado.\n');
      return;
    }

    livros.remove(livro);
    print('\nLivro removido com sucesso!\n');
  }
}

String lerTexto(String mensagem) {
  while (true) {
    stdout.write(mensagem);
    String? valor = stdin.readLineSync();

    if (valor != null && valor.trim().isNotEmpty) {
      return valor.trim();
    }

    print('Entrada inválida. Tente novamente.');
  }
}

int lerInteiro(String mensagem) {
  while (true) {
    stdout.write(mensagem);
    String? valor = stdin.readLineSync();
    int? numero = int.tryParse(valor ?? '');

    if (numero != null) {
      return numero;
    }

    print('Valor inválido. Digite um número inteiro.');
  }
}

void exibirMenu() {
  print('=== SISTEMA DE BIBLIOTECA ===');
  print('1 - Cadastrar livro');
  print('2 - Listar livros');
  print('3 - Atualizar livro');
  print('4 - Remover livro');
  print('5 - Sair');
}

void main() {
  Biblioteca biblioteca = Biblioteca();

  while (true) {
    exibirMenu();
    int opcao = lerInteiro('Escolha uma opção: ');

    switch (opcao) {
      case 1:
        print('\n=== CADASTRAR LIVRO ===');
        String id = lerTexto('Digite o ID do livro: ');
        String titulo = lerTexto('Digite o título do livro: ');
        String autor = lerTexto('Digite o autor do livro: ');
        int ano = lerInteiro('Digite o ano de publicação: ');

        Livro livro = Livro(
          id: id,
          titulo: titulo,
          autor: autor,
          anoPublicacao: ano,
        );

        biblioteca.cadastrarLivro(livro);
        break;

      case 2:
        biblioteca.listarLivros();
        break;

      case 3:
        String id = lerTexto('\nDigite o ID do livro que deseja atualizar: ');
        biblioteca.atualizarLivro(id);
        break;

      case 4:
        String id = lerTexto('\nDigite o ID do livro que deseja remover: ');
        biblioteca.removerLivro(id);
        break;

      case 5:
        print('\nEncerrando o sistema...');
        return;

      default:
        print('\nOpção inválida. Tente novamente.\n');
    }
  }
}