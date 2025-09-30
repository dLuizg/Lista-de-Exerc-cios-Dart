/*5) Buscar produto pelo nome
• Usando a lista do exercício anterior,
• Perguntar ao usuário um nome de produto,
• Percorrer a lista e exibir o preço correspondente (ou “não encontrado”).*/
import 'dart:io';

void main() {
  // Lista de produtos (cada produto é um Map)
  List<Map<String, dynamic>> produtos = [];

  // Ler 3 produtos
  for (int i = 1; i <= 3; i++) {
    stdout.write("Digite o nome do $iº produto: ");
    String? nome = stdin.readLineSync();

    stdout.write("Digite o preço do $iº produto: ");
    double preco = double.parse(stdin.readLineSync()!);

    produtos.add({
      "nome": nome,
      "preco": preco,
    });
  }

  // Perguntar produto a buscar
  stdout.write("\nDigite o nome do produto que deseja buscar: ");
  String? busca = stdin.readLineSync();

  bool encontrado = false;

  // Percorrer a lista
  for (var p in produtos) {
    if (p['nome'] == busca) {
      print("Preço do produto '${p['nome']}': R\$ ${p['preco']}");
      encontrado = true;
      break;
    }
  }

  if (!encontrado) {
    print("Produto não encontrado.");
  }
}
