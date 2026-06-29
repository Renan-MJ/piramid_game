import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:signals/signals_flutter.dart';
import '../viewmodels/aluno_viewmodel.dart';
import '../../data/models/aluno.dart';

class HomeScreen extends StatefulWidget {
  final AlunoViewModel viewModel;

  const HomeScreen({super.key, required this.viewModel});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.carregar();
  }

  Future<void> _confirmarRemocao(Aluno aluno) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Remover aluno'),
        content: Text('Deseja remover ${aluno.nome}?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancelar')),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Remover')),
        ],
      ),
    );
    if (ok == true) {
      await widget.viewModel.remover(aluno.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Watch((context) {
      final vm = widget.viewModel;
      final lista = vm.alunos.value;
      final escuro = vm.temaEscuro.value;
      final color = Theme.of(context).colorScheme.primary;

      return Scaffold(
        appBar: AppBar(
          title: const Text('PiramidGame IFPR - PGUA'),
          actions: [
            IconButton(
              icon: Icon(escuro ? Icons.light_mode : Icons.dark_mode),
              onPressed: vm.alternarTema,
              tooltip: 'Alternar tema',
            ),
            IconButton(
              icon: const Icon(Icons.leaderboard),
              onPressed: () => context.push('/ranking'),
              tooltip: 'Ranking',
            ),
            IconButton(
              icon: const Icon(Icons.info_outline),
              onPressed: () => context.push('/sobre'),
              tooltip: 'Sobre',
            ),
          ],
        ),
        body: lista.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.person_off, size: 64, color: color.withOpacity(0.4)),
                    const SizedBox(height: 16),
                    Text(
                      'Nenhum aluno cadastrado',
                      style: TextStyle(color: color.withOpacity(0.6), fontSize: 16),
                    ),
                    const SizedBox(height: 8),
                    const Text('Toque no + para adicionar', style: TextStyle(color: Colors.grey)),
                  ],
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: lista.length,
                itemBuilder: (context, i) {
                  final aluno = lista[i];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      leading: CircleAvatar(
                        backgroundColor: color,
                        child: Text(
                          aluno.nome[0].toUpperCase(),
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                      title: Text(aluno.nome, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text('${aluno.apelido} • ${aluno.curso} ${aluno.turmaAno}'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '${aluno.nivelLenda}',
                                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color),
                              ),
                              const Text('pts', style: TextStyle(fontSize: 11, color: Colors.grey)),
                            ],
                          ),
                          const SizedBox(width: 8),
                          PopupMenuButton<String>(
                            onSelected: (v) {
                              if (v == 'ver') context.push('/detalhe/${aluno.id}');
                              if (v == 'editar') context.push('/cadastro', extra: aluno);
                              if (v == 'remover') _confirmarRemocao(aluno);
                            },
                            itemBuilder: (_) => [
                              const PopupMenuItem(value: 'ver', child: Text('Ver detalhes')),
                              const PopupMenuItem(value: 'editar', child: Text('Editar')),
                              const PopupMenuItem(value: 'remover', child: Text('Remover')),
                            ],
                          ),
                        ],
                      ),
                      onTap: () => context.push('/detalhe/${aluno.id}'),
                    ),
                  );
                },
              ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => context.push('/cadastro'),
          child: const Icon(Icons.add),
        ),
      );
    });
  }
}
