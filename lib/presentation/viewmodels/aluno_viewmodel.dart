import 'package:flutter/material.dart';
import 'package:signals/signals.dart';
import '../../data/models/aluno.dart';
import '../../core/result/result.dart';
import '../../domain/facade/aluno_facade.dart';
import 'command.dart';

class AlunoViewModel extends ChangeNotifier {
  final AlunoFacade _facade;

  AlunoViewModel(this._facade);

  final Signal<List<Aluno>> alunos = signal([]);
  final Signal<List<Aluno>> ranking = signal([]);
  final Signal<bool> temaEscuro = signal(false);
  final Signal<String?> mensagemErro = signal(null);

  final Command carregarCommand = Command();
  final Command cadastrarCommand = Command();
  final Command alterarCommand = Command();
  final Command removerCommand = Command();
  final Command rankingCommand = Command();
  final Command temaCommand = Command();

  Future<void> carregar() async {
    await carregarCommand.execute(() async {
      final result = await _facade.buscarTodos();
      if (result.isSuccess) {
        alunos.value = result.value!;
      } else {
        mensagemErro.value = result.error;
      }
    });
  }

  Future<void> cadastrar(Aluno aluno) async {
    await cadastrarCommand.execute(() async {
      final result = await _facade.cadastrarAluno(aluno);
      if (result.isSuccess) {
        await carregar();
      } else {
        mensagemErro.value = result.error;
      }
    });
  }

  Future<void> alterar(Aluno aluno) async {
    await alterarCommand.execute(() async {
      final result = await _facade.alterarAluno(aluno);
      if (result.isSuccess) {
        await carregar();
      } else {
        mensagemErro.value = result.error;
      }
    });
  }

  Future<void> remover(String id) async {
    await removerCommand.execute(() async {
      final result = await _facade.removerAluno(id);
      if (result.isSuccess) {
        await carregar();
      } else {
        mensagemErro.value = result.error;
      }
    });
  }

  Future<void> carregarRanking() async {
    await rankingCommand.execute(() async {
      final result = await _facade.calcularRanking();
      if (result.isSuccess) {
        ranking.value = result.value!;
      } else {
        mensagemErro.value = result.error;
      }
    });
  }

  Future<void> alternarTema() async {
    await temaCommand.execute(() async {
      final novoTema = !temaEscuro.value;
      final result = await _facade.alterarTema(novoTema);
      if (result.isSuccess) {
        temaEscuro.value = novoTema;
      }
    });
  }

  Future<void> carregarTema() async {
    final result = await _facade.buscarTema();
    if (result.isSuccess) {
      temaEscuro.value = result.value!;
    }
  }

  void limparErro() {
    mensagemErro.value = null;
  }
}
