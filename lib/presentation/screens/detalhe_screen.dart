import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:signals/signals_flutter.dart';
import '../../data/models/aluno.dart';
import '../viewmodels/aluno_viewmodel.dart';

class DetalheScreen extends StatelessWidget {
  final AlunoViewModel viewModel;
  final String alunoId;

  const DetalheScreen({super.key, required this.viewModel, required this.alunoId});

  @override
  Widget build(BuildContext context) {
    return Watch((context) {
      final lista = viewModel.alunos.value;
      final aluno = lista.cast<Aluno?>().firstWhere((a) => a?.id == alunoId, orElse: () => null);
      final color = Theme.of(context).colorScheme.primary;

      if (aluno == null) {
        return Scaffold(
          appBar: AppBar(title: const Text('Detalhes')),
          body: const Center(child: Text('Aluno não encontrado')),
        );
      }

      return Scaffold(
        appBar: AppBar(
          title: Text(aluno.nome),
          actions: [
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () => context.push('/cadastro', extra: aluno),
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Center(
              child: CircleAvatar(
                radius: 40,
                backgroundColor: color,
                child: Text(
                  aluno.nome[0].toUpperCase(),
                  style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: Column(
                children: [
                  Text(aluno.nome, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  Text('"${aluno.apelido}"', style: const TextStyle(color: Colors.grey, fontSize: 15)),
                  const SizedBox(height: 4),
                  Text('${aluno.curso} • ${aluno.turmaAno}'),
                  const SizedBox(height: 4),
                  Text(
                    'Nasc: ${aluno.dataNascimento.day.toString().padLeft(2, '0')}/'
                    '${aluno.dataNascimento.month.toString().padLeft(2, '0')}/'
                    '${aluno.dataNascimento.year}',
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text('Nível Lenda', style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 14)),
                    Text(
                      '${aluno.nivelLenda}',
                      style: TextStyle(color: color, fontSize: 48, fontWeight: FontWeight.bold),
                    ),
                    const Text('pontos', style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text('Critérios', style: TextStyle(fontWeight: FontWeight.bold, color: color, fontSize: 16)),
            const SizedBox(height: 8),
            ...List.generate(nomesCriterios.length, (i) {
              final nota = aluno.criterios[i];
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    Expanded(child: Text(nomesCriterios[i])),
                    Row(
                      children: List.generate(5, (j) => Icon(
                        j < nota ? Icons.star : Icons.star_border,
                        color: color,
                        size: 20,
                      )),
                    ),
                    const SizedBox(width: 8),
                    SizedBox(
                      width: 20,
                      child: Text('$nota', style: const TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      );
    });
  }
}
