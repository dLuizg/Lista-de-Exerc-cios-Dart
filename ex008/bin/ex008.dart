/*8) Cadastro de sensores
• Ler nome, valor e unidade de 4 sensores.
• Armazenar em List<Map<String,dynamic>>.
• Percorrer com for-in e:
• se valor > 30, imprimir ALERTA ao lado do sensor
• caso contrário, imprimir OK */

import 'dart:io';

void main() {
  // Lista de sensores
  List<Map<String, dynamic>> sensores = [];

  // Ler 4 sensores
  for (int i = 1; i <= 4; i++) {
    stdout.write("Digite o nome do $iº sensor: ");
    String? nome = stdin.readLineSync();

    stdout.write("Digite o valor do $iº sensor: ");
    double valor = double.parse(stdin.readLineSync()!);

    stdout.write("Digite a unidade do $iº sensor: ");
    String? unidade = stdin.readLineSync();

    sensores.add({
      "nome": nome,
      "valor": valor,
      "unidade": unidade,
    });
  }

  print("\n--- Relatório dos sensores ---");
  // Percorrer com for-in
  for (var s in sensores) {
    if (s["valor"] > 30) {
      print("${s['nome']} - ${s['valor']} ${s['unidade']} -> ALERTA");
    } else {
      print("${s['nome']} - ${s['valor']} ${s['unidade']} -> OK");
    }
  }
}
