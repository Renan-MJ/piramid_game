import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../data/models/aluno.dart';
import '../viewmodels/aluno_viewmodel.dart';
import '../widgets/star_rating.dart';
import '../../domain/usecases/aluno_usecases.dart';

class CadastroScreen extends StatefulWidget {
  final AlunoViewModel viewModel;
  final Aluno? alunoEdicao;

  const CadastroScreen({super.key, required this.viewModel, this.alunoEdicao});

  @override
  State<CadastroScreen> createState() => _CadastroScreenState();
}

class _CadastroScreenState extends State<CadastroScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nomeCtrl;
  late TextEditingController _apelidoCtrl;
  late String _curso;
  late int _turmaAno;
  late DateTime _dataNascimento;
  late List<int> _criterios;

  bool get isEdicao => widget.alunoEdicao != null;

  @override
  void initState() {
    super.initState();
    final a = widget.alunoEdicao;
    _nomeCtrl = TextEditingController(text: a?.nome ?? '');
    _apelidoCtrl = TextEditingController(text: a?.apelido ?? '');
    _curso = a?.curso ?? cursos.first;
    _turmaAno = a?.turmaAno ?? 2024;
    _dataNascimento = a?.dataNascimento ?? DateTime(2000, 1, 1);
    _criterios = a?.criterios != null ? List.from(a!.criterios) : List.filled(15, 3);
  }

  @override
  void dispose() {
    _nomeCtrl.dispose();
    _apelidoCtrl.dispose();
    super.dispose();
  }

  Future<void> _selecionarData() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dataNascimento,
      firstDate: DateTime(1980),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => _dataNascimento = picked);
  }

  Future<void> _salvar() async {
    if (!_formKey.currentState!.validate()) return;
    final aluno = Aluno(
      id: isEdicao ? widget.alunoEdicao!.id : gerarId(),
      nome: _nomeCtrl.text.trim(),
      apelido: _apelidoCtrl.text.trim(),
      curso: _curso,
      turmaAno: _turmaAno,
      dataNascimento: _dataNascimento,
      criterios: _criterios,
    );
    if (isEdicao) {
      await widget.viewModel.alterar(aluno);
    } else {
      await widget.viewModel.cadastrar(aluno);
    }
    if (mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEdicao ? 'Editar Aluno' : 'Novo Aluno'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('Dados do Aluno', style: TextStyle(fontWeight: FontWeight.bold, color: color, fontSize: 16)),
            const SizedBox(height: 12),
            TextFormField(
              controller: _nomeCtrl,
              decoration: const InputDecoration(labelText: 'Nome *'),
              validator: (v) => v == null || v.trim().isEmpty ? 'Nome obrigatório' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _apelidoCtrl,
              decoration: const InputDecoration(labelText: 'Apelido'),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _curso,
              decoration: const InputDecoration(labelText: 'Curso'),
              items: cursos.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
              onChanged: (v) => setState(() => _curso = v!),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<int>(
              value: _turmaAno,
              decoration: const InputDecoration(labelText: 'Turma/Ano'),
              items: List.generate(2026 - 1998 + 1, (i) => 1998 + i)
                  .map((a) => DropdownMenuItem(value: a, child: Text('$a')))
                  .toList(),
              onChanged: (v) => setState(() => _turmaAno = v!),
            ),
            const SizedBox(height: 12),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Data de Nascimento'),
              subtitle: Text(
                '${_dataNascimento.day.toString().padLeft(2, '0')}/'
                '${_dataNascimento.month.toString().padLeft(2, '0')}/'
                '${_dataNascimento.year}',
              ),
              trailing: Icon(Icons.calendar_today, color: color),
              onTap: _selecionarData,
            ),
            const Divider(height: 32),
            Text('Critérios de Popularidade', style: TextStyle(fontWeight: FontWeight.bold, color: color, fontSize: 16)),
            const SizedBox(height: 12),
            ...List.generate(nomesCriterios.length, (i) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: Row(
                  children: [
                    Expanded(child: Text(nomesCriterios[i])),
                    StarRating(
                      valor: _criterios[i],
                      onChanged: (v) => setState(() => _criterios[i] = v),
                    ),
                  ],
                ),
              );
            }),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _salvar,
              child: Text(isEdicao ? 'Salvar Alterações' : 'Cadastrar Aluno'),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
