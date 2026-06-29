import '../../data/models/aluno.dart';
import '../../core/result/result.dart';
import '../usecases/aluno_usecases.dart';

class AlunoFacade {
  final CadastrarAlunoUseCase _cadastrar;
  final AlterarAlunoUseCase _alterar;
  final RemoverAlunoUseCase _remover;
  final BuscarTodosAlunosUseCase _buscarTodos;
  final BuscarAlunoPorIdUseCase _buscarPorId;
  final CalcularRankingUseCase _ranking;
  final AlterarTemaUseCase _alterarTema;
  final BuscarTemaUseCase _buscarTema;

  AlunoFacade({
    required CadastrarAlunoUseCase cadastrar,
    required AlterarAlunoUseCase alterar,
    required RemoverAlunoUseCase remover,
    required BuscarTodosAlunosUseCase buscarTodos,
    required BuscarAlunoPorIdUseCase buscarPorId,
    required CalcularRankingUseCase ranking,
    required AlterarTemaUseCase alterarTema,
    required BuscarTemaUseCase buscarTema,
  })  : _cadastrar = cadastrar,
        _alterar = alterar,
        _remover = remover,
        _buscarTodos = buscarTodos,
        _buscarPorId = buscarPorId,
        _ranking = ranking,
        _alterarTema = alterarTema,
        _buscarTema = buscarTema;

  Future<Result<void>> cadastrarAluno(Aluno aluno) => _cadastrar.execute(aluno);
  Future<Result<void>> alterarAluno(Aluno aluno) => _alterar.execute(aluno);
  Future<Result<void>> removerAluno(String id) => _remover.execute(id);
  Future<Result<List<Aluno>>> buscarTodos() => _buscarTodos.execute();
  Future<Result<Aluno?>> buscarPorId(String id) => _buscarPorId.execute(id);
  Future<Result<List<Aluno>>> calcularRanking() => _ranking.execute();
  Future<Result<void>> alterarTema(bool escuro) => _alterarTema.execute(escuro);
  Future<Result<bool>> buscarTema() => _buscarTema.execute();
}
