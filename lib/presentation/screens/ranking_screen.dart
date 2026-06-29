import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:signals/signals_flutter.dart';
import '../viewmodels/aluno_viewmodel.dart';

class RankingScreen extends StatefulWidget {
  final AlunoViewModel viewModel;

  const RankingScreen({super.key, required this.viewModel});

  @override
  State<RankingScreen> createState() => _RankingScreenState();
}

class _RankingScreenState extends State<RankingScreen> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.carregarRanking();
  }

  @override
  Widget build(BuildContext context) {
    return Watch((context) {
      final lista = widget.viewModel.ranking.value;
      final color = Theme.of(context).colorScheme.primary;

      const medalhas = ['🥇', '🥈', '🥉'];

      return Scaffold(
        appBar: AppBar(title: const Text('Ranking de Popularidade')),
        body: lista.isEmpty
            ? const Center(child: Text('Nenhum aluno no ranking'))
            : ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: lista.length,
                itemBuilder: (context, i) {
                  final aluno = lista[i];
                  final destaque = i < 3;
                  return Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    color: destaque ? color.withOpacity(0.08) : null,
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                      leading: destaque
                          ? Text(medalhas[i], style: const TextStyle(fontSize: 28))
                          : CircleAvatar(
                              backgroundColor: color.withOpacity(0.15),
                              child: Text('${i + 1}', style: TextStyle(color: color, fontWeight: FontWeight.bold)),
                            ),
                      title: Text(
                        aluno.nome,
                        style: TextStyle(
                          fontWeight: destaque ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                      subtitle: Text('"${aluno.apelido}" • ${aluno.curso} ${aluno.turmaAno}'),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '${aluno.nivelLenda}',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: destaque ? color : null,
                            ),
                          ),
                          const Text('pts', style: TextStyle(fontSize: 11, color: Color.fromARGB(255, 247, 247, 247))),
                        ],
                      ),
                      onTap: () => context.push('/detalhe/${aluno.id}'),
                    ),
                  );
                },
              ),
      );
    });
  }
}
