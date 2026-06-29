import 'package:uuid/uuid.dart';
import '../../data/models/aluno.dart';
import '../../data/repositories/aluno_repository.dart';
import '../../core/result/result.dart';

class CadastrarAlunoUseCase {
  final AlunoRepository _repository;
  CadastrarAlunoUseCase(this._repository);

  Future<Result<void>> execute(Aluno aluno) async {
    if (aluno.nome.trim().isEmpty) return const Failure('Nome é obrigatório');
    final result = await _repository.buscarTodos();
    if (result.isFailure) return Failure(result.error!);
    final lista = result.value!;
    lista.add(aluno);
    return _repository.salvarTodos(lista);
  }
}

class AlterarAlunoUseCase {
  final AlunoRepository _repository;
  AlterarAlunoUseCase(this._repository);

  Future<Result<void>> execute(Aluno aluno) async {
    if (aluno.nome.trim().isEmpty) return const Failure('Nome é obrigatório');
    final result = await _repository.buscarTodos();
    if (result.isFailure) return Failure(result.error!);
    final lista = result.value!;
    final idx = lista.indexWhere((a) => a.id == aluno.id);
    if (idx == -1) return const Failure('Aluno não encontrado');
    lista[idx] = aluno;
    return _repository.salvarTodos(lista);
  }
}

class RemoverAlunoUseCase {
  final AlunoRepository _repository;
  RemoverAlunoUseCase(this._repository);

  Future<Result<void>> execute(String id) async {
    final result = await _repository.buscarTodos();
    if (result.isFailure) return Failure(result.error!);
    final lista = result.value!.where((a) => a.id != id).toList();
    return _repository.salvarTodos(lista);
  }
}

class BuscarTodosAlunosUseCase {
  final AlunoRepository _repository;
  BuscarTodosAlunosUseCase(this._repository);

  Future<Result<List<Aluno>>> execute() async {
    return _repository.buscarTodos();
  }
}

class BuscarAlunoPorIdUseCase {
  final AlunoRepository _repository;
  BuscarAlunoPorIdUseCase(this._repository);

  Future<Result<Aluno?>> execute(String id) async {
    final result = await _repository.buscarTodos();
    if (result.isFailure) return Failure(result.error!);
    try {
      final aluno = result.value!.firstWhere((a) => a.id == id);
      return Success(aluno);
    } catch (_) {
      return const Success(null);
    }
  }
}

class CalcularRankingUseCase {
  final AlunoRepository _repository;
  CalcularRankingUseCase(this._repository);

  Future<Result<List<Aluno>>> execute() async {
    final result = await _repository.buscarTodos();
    if (result.isFailure) return Failure(result.error!);
    final lista = result.value!;
    lista.sort((a, b) => b.nivelLenda.compareTo(a.nivelLenda));
    return Success(lista);
  }
}

class AlterarTemaUseCase {
  final AlunoRepository _repository;
  AlterarTemaUseCase(this._repository);

  Future<Result<void>> execute(bool escuro) async {
    return _repository.salvarTema(escuro);
  }
}

class BuscarTemaUseCase {
  final AlunoRepository _repository;
  BuscarTemaUseCase(this._repository);

  Future<Result<bool>> execute() async {
    return _repository.buscarTema();
  }
}

String gerarId() => const Uuid().v4();
