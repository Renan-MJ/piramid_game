import '../models/aluno.dart';
import '../services/aluno_service.dart';
import '../../core/result/result.dart';

class AlunoRepository {
  final AlunoService _service;

  AlunoRepository(this._service);

  Future<Result<List<Aluno>>> buscarTodos() async {
    final result = await _service.buscarTodos();
    if (result.isFailure) return Failure(result.error!);
    final lista = result.value!.map((m) => Aluno.fromMap(m)).toList();
    return Success(lista);
  }

  Future<Result<void>> salvarTodos(List<Aluno> alunos) async {
    final mapas = alunos.map((a) => a.toMap()).toList();
    return _service.salvarTodos(mapas);
  }

  Future<Result<bool>> buscarTema() async {
    return _service.buscarTema();
  }

  Future<Result<void>> salvarTema(bool escuro) async {
    return _service.salvarTema(escuro);
  }
}
