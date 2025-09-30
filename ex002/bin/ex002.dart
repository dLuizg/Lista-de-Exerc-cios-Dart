/*2) Números pares e ímpares
• Ler 6 números inteiros do usuário e armazenar em uma List<int>.
• Percorrer a lista com for-in.
• Exibir apenas os números pares e a quantidade de ímpares. */

import 'dart:io';

void main() {
  // Lista para armazenar os números
  List<int> numeros = [];

  // Ler 6 números inteiros do usuário
  for (int i = 1; i <= 6; i++) {
    stdout.write("Digite o $iº número inteiro: ");
    int numero = int.parse(stdin.readLineSync()!);
    numeros.add(numero);
  }

  int qtdImpares = 0;

  print("\n--- Números pares ---");
  // Percorrer a lista com for-in
  for (var n in numeros) {
    if (n % 2 == 0) {
      print(n);
    } else {
      qtdImpares++;
    }
  }

  print("\nQuantidade de ímpares: $qtdImpares");
}
