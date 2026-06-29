import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/result/result.dart';

class AlunoService {
  static const _key = 'alunos';

  Future<Result<List<Map<String, dynamic>>>> buscarTodos() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final json = prefs.getString(_key);
      if (json == null) return const Success([]);
      final lista = List<Map<String, dynamic>>.from(jsonDecode(json));
      return Success(lista);
    } catch (e) {
      return Failure('Erro ao buscar alunos: $e');
    }
  }

  Future<Result<void>> salvarTodos(List<Map<String, dynamic>> alunos) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_key, jsonEncode(alunos));
      return const Success(null);
    } catch (e) {
      return Failure('Erro ao salvar alunos: $e');
    }
  }

  Future<Result<void>> limparTodos() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_key);
      return const Success(null);
    } catch (e) {
      return Failure('Erro ao limpar dados: $e');
    }
  }

  Future<Result<bool>> buscarTema() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return Success(prefs.getBool('temaEscuro') ?? false);
    } catch (e) {
      return Failure('Erro ao buscar tema: $e');
    }
  }

  Future<Result<void>> salvarTema(bool escuro) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('temaEscuro', escuro);
      return const Success(null);
    } catch (e) {
      return Failure('Erro ao salvar tema: $e');
    }
  }
}
