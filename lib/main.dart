import 'package:flutter/material.dart';
import 'package:signals/signals_flutter.dart';
import 'core/theme/app_theme.dart';
import 'data/services/aluno_service.dart';
import 'data/repositories/aluno_repository.dart';
import 'domain/usecases/aluno_usecases.dart';
import 'domain/facade/aluno_facade.dart';
import 'presentation/viewmodels/aluno_viewmodel.dart';
import 'presentation/screens/router.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const PiramidGameApp());
}

class PiramidGameApp extends StatefulWidget {
  const PiramidGameApp({super.key});

  @override
  State<PiramidGameApp> createState() => _PiramidGameAppState();
}

class _PiramidGameAppState extends State<PiramidGameApp> {
  late final AlunoViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    final service = AlunoService();
    final repository = AlunoRepository(service);

    final facade = AlunoFacade(
      cadastrar: CadastrarAlunoUseCase(repository),
      alterar: AlterarAlunoUseCase(repository),
      remover: RemoverAlunoUseCase(repository),
      buscarTodos: BuscarTodosAlunosUseCase(repository),
      buscarPorId: BuscarAlunoPorIdUseCase(repository),
      ranking: CalcularRankingUseCase(repository),
      alterarTema: AlterarTemaUseCase(repository),
      buscarTema: BuscarTemaUseCase(repository),
    );

    _viewModel = AlunoViewModel(facade);
    _viewModel.carregarTema();
  }

  @override
  Widget build(BuildContext context) {
    return Watch((context) {
      final escuro = _viewModel.temaEscuro.value;
      final router = buildRouter(_viewModel);

      return MaterialApp.router(
        title: 'PiramidGame IFPR',
        debugShowCheckedModeBanner: false,
        theme: lightTheme(),
        darkTheme: darkTheme(),
        themeMode: escuro ? ThemeMode.dark : ThemeMode.light,
        routerConfig: router,
      );
    });
  }
}
