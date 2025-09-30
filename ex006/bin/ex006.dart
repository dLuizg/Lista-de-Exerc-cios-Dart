/*6) Contagem de aprovados
• Criar uma lista de mapas representando alunos:
• nome, nota
• Ler 4 alunos e suas notas.
• Com for-in, contar quantos têm nota >= 6 e exibir os nomes dos aprovados. */
import 'dart:io';

void main() {
  // Lista de alunos
  List<Map<String, dynamic>> alunos = [];

  // Ler 4 alunos
  for (int i = 1; i <= 4; i++) {
    stdout.write("Digite o nome do $iº aluno: ");
    String? nome = stdin.readLineSync();

    stdout.write("Digite a nota do $iº aluno: ");
    double nota = double.parse(stdin.readLineSync()!);

    alunos.add({
      "nome": nome,
      "nota": nota,
    });
  }

  int aprovados = 0;

  print("\n--- Alunos aprovados ---");
  // Percorrer a lista
  for (var a in alunos) {
    if (a['nota'] >= 6) {
      print("${a['nome']} - Nota: ${a['nota']}");
      aprovados++;
    }
  }

  print("\nQuantidade de aprovados: $aprovados");
}
