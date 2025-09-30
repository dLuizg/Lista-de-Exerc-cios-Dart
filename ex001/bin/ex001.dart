/*1) Cadastro simples de nomes
• Ler 5 nomes digitados pelo usuário.
• Armazenar em uma List<String>.
• Ao final, exibir todos os nomes usando for-in. */

import 'dart:io';

void main() {
  // Lista para armazenar os nomes
  List<String> nomes = [];

  // Ler 5 nomes do usuário
  for (int i = 1; i <= 5; i++) {
    stdout.write("Digite o $iº nome: ");
    String? nome = stdin.readLineSync();
    if (nome != null && nome.isNotEmpty) {
      nomes.add(nome);
    }
  }

  print("\n--- Lista de nomes cadastrados ---");
  // Exibir todos os nomes usando for-in
  for (var nome in nomes) {
    print(nome);
  }
}
