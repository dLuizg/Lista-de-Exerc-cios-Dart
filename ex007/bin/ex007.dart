/*7) Maior e menor valor da lista
• Ler 6 números em uma lista.
• Usar for-in para descobrir o maior e o menor número digitado.
• Exibir os dois valores no final. */

import 'dart:io';

void main() {
  // Lista para armazenar os números
  List<int> numeros = [];

  // Ler 6 números inteiros
  for (int i = 1; i <= 6; i++) {
    stdout.write("Digite o $iº número: ");
    int numero = int.parse(stdin.readLineSync()!);
    numeros.add(numero);
  }

  // Inicializa maior e menor com o primeiro elemento
  int maior = numeros[0];
  int menor = numeros[0];

  // Descobrir maior e menor usando for-in
  for (var n in numeros) {
    if (n > maior) {
      maior = n;
    }
    if (n < menor) {
      menor = n;
    }
  }

  print("\nMaior valor: $maior");
  print("Menor valor: $menor");
}
