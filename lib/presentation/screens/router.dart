import 'package:go_router/go_router.dart';
import '../screens/splash_screen.dart';
import '../screens/home_screen.dart';
import '../screens/cadastro_screen.dart';
import '../screens/detalhe_screen.dart';
import '../screens/ranking_screen.dart';
import '../screens/sobre_screen.dart';
import '../viewmodels/aluno_viewmodel.dart';

GoRouter buildRouter(AlunoViewModel viewModel) {
  return GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => HomeScreen(viewModel: viewModel),
      ),
      GoRoute(
        path: '/cadastro',
        builder: (context, state) {
          final aluno = state.extra;
          return CadastroScreen(viewModel: viewModel, alunoEdicao: aluno as dynamic);
        },
      ),
      GoRoute(
        path: '/detalhe/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return DetalheScreen(viewModel: viewModel, alunoId: id);
        },
      ),
      GoRoute(
        path: '/ranking',
        builder: (context, state) => RankingScreen(viewModel: viewModel),
      ),
      GoRoute(
        path: '/sobre',
        builder: (context, state) => const SobreScreen(),
      ),
    ],
  );
}
