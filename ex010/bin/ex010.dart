/*10) Relatório final
• Usar a lista de sensores do exercício 9.
• Percorrer com for-in e exibir no formato:

Sensor: Temperatura | Valor: 28.5 °C | Status: ALERTA */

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

  // Relatório final
  print("\n--- Relatório Final dos Sensores ---");
  for (var s in sensores) {
    String status = (s["valor"] > 30) ? "ALERTA" : "OK";
    print("Sensor: ${s['nome']} | Valor: ${s['valor']} ${s['unidade']} | Status: $status");
  }
}
