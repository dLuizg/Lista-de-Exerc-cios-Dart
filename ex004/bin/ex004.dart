/*4) Produtos e preços
Criar uma List<Map<String,dynamic>> onde cada produto tem:
nome (String) e preco (double)
Ler 3 produtos e seus preços pelo teclado.
Exibir todos com for-in.*/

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

    // Criar o mapa e adicionar na lista
    produtos.add({
      "nome": nome,
      "preco": preco,
    });
  }

  print("\n--- Lista de produtos ---");
  // Exibir todos os produtos
  for (var p in produtos) {
    print("Produto: ${p['nome']} - Preço: R\$ ${p['preco']}");
  }
}
