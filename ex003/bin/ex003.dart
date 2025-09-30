/*3) Lista de notas e média
• Ler 4 notas (double) e guardar em uma lista.
• Calcular a média com um laço for-in.
• Exibir a média e uma mensagem usando if:
• >= 6: Aprovado
• < 6: Reprovado*/

import 'dart:io';

void main() {
  // Lista para armazenar as notas
  List<double> notas = [];

  // Ler 4 notas
  for (int i = 1; i <= 4; i++) {
    stdout.write("Digite a ${i}ª nota: ");
    double nota = double.parse(stdin.readLineSync()!);
    notas.add(nota);
  }

  // Calcular a média
  double soma = 0;
  for (var n in notas) {
    soma += n;
  }
  double media = soma / notas.length;

  // Exibir resultado
  print("\nMédia: $media");

  if (media >= 6) {
    print("Situação: Aprovado");
  } else {
    print("Situação: Reprovado");
  }
}
