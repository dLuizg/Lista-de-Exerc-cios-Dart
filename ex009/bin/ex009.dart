/*9) Atualizar valor de um item
• Usar a lista de sensores do exercício anterior.
• Pedir ao usuário o nome de um sensor para atualizar.
• Se existir, pedir o novo valor e atualizar o mapa.
• Imprimir a lista atualizada. */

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

  // Perguntar qual sensor atualizar
  stdout.write("\nDigite o nome do sensor que deseja atualizar: ");
  String? busca = stdin.readLineSync();
  bool encontrado = false;

  for (var s in sensores) {
    if (s["nome"] == busca) {
      stdout.write("Digite o novo valor para ${s['nome']}: ");
      double novoValor = double.parse(stdin.readLineSync()!);
      s["valor"] = novoValor;
      encontrado = true;
      break;
    }
  }

  if (!encontrado) {
    print("Sensor não encontrado.");
  }

  print("\n--- Lista atualizada de sensores ---");
  for (var s in sensores) {
    print("${s['nome']} - ${s['valor']} ${s['unidade']}");
  }
}
