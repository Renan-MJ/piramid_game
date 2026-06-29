import 'dart:convert';

class Aluno {
  final String id;
  final String nome;
  final String apelido;
  final String curso;
  final int turmaAno;
  final DateTime dataNascimento;
  final List<int> criterios;

  Aluno({
    required this.id,
    required this.nome,
    required this.apelido,
    required this.curso,
    required this.turmaAno,
    required this.dataNascimento,
    required this.criterios,
  });

  int get nivelLenda => criterios.fold(0, (a, b) => a + b);

  Aluno copyWith({
    String? nome,
    String? apelido,
    String? curso,
    int? turmaAno,
    DateTime? dataNascimento,
    List<int>? criterios,
  }) {
    return Aluno(
      id: id,
      nome: nome ?? this.nome,
      apelido: apelido ?? this.apelido,
      curso: curso ?? this.curso,
      turmaAno: turmaAno ?? this.turmaAno,
      dataNascimento: dataNascimento ?? this.dataNascimento,
      criterios: criterios ?? this.criterios,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nome': nome,
      'apelido': apelido,
      'curso': curso,
      'turmaAno': turmaAno,
      'dataNascimento': dataNascimento.toIso8601String(),
      'criterios': criterios,
    };
  }

  factory Aluno.fromMap(Map<String, dynamic> map) {
    return Aluno(
      id: map['id'],
      nome: map['nome'],
      apelido: map['apelido'],
      curso: map['curso'],
      turmaAno: map['turmaAno'],
      dataNascimento: DateTime.parse(map['dataNascimento']),
      criterios: List<int>.from(map['criterios']),
    );
  }

  String toJson() => jsonEncode(toMap());

  factory Aluno.fromJson(String source) => Aluno.fromMap(jsonDecode(source));
}

const List<String> cursos = ['INFO', 'MEC', 'MAMB', 'PROD', 'TADS', 'TGA'];

const List<String> nomesCriterios = [
  'Resenha',
  'Presença VIP',
  'Aura',
  'Modo Parceiro',
  'Carisma Natural',
  'Humor de Milhões',
  'Energia de Grupo',
  'Criatividade Caótica',
  'Modo Atleta',
  'Talento de Palco',
  'Drip Escolar',
  'Coração de Dorama',
  'Queridinho dos Professores',
  'Cérebro Turbo',
  'Caos Controlado',
];
