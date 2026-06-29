import 'package:flutter/material.dart';

class SobreScreen extends StatelessWidget {
  const SobreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    return Scaffold(
      appBar: AppBar(title: const Text('Sobre o App')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: Icon(Icons.emoji_events, size: 72, color: color),
          ),
          const SizedBox(height: 16),
          Center(
            child: Text(
              'PiramidGame IFPR-Pgua',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color),
            ),
          ),
          const SizedBox(height: 4),
          const Center(
            child: Text('Ranking de Popularidade dos Alunos', style: TextStyle(color: Colors.grey)),
          ),
          const SizedBox(height: 24),
          _secao(color, 'Objetivo'),
          const Text(
            'O Ranking de Popularidade dos Alunos é um aplicativo desenvolvido em Flutter para fins didáticos. '
            'Ele permite cadastrar alunos do IFPR – Campus Paranaguá e avaliá-los em critérios descontraídos de convivência, destaque e participação na turma.',
          ),
          const SizedBox(height: 16),
          _secao(color, 'Como funciona'),
          const Text(
            'Cada aluno recebe notas de 1 a 5 estrelas em 15 categorias. A soma dessas notas forma o Nível Lenda, '
            'que vai de 15 a 75 pontos e é usado para organizar o ranking geral.',
          ),
          const SizedBox(height: 16),
          _secao(color, 'Critérios de avaliação'),
          const Text(
            'Resenha, Presença VIP, Aura, Modo Parceiro, Carisma Natural, Humor de Milhões, Energia de Grupo, '
            'Criatividade Caótica, Modo Atleta, Talento de Palco, Drip Escolar, Coração de Dorama, '
            'Queridinho dos Professores, Cérebro Turbo e Caos Controlado.',
          ),
          const SizedBox(height: 16),
          _secao(color, 'Armazenamento'),
          const Text(
            'Todos os dados são armazenados localmente no dispositivo utilizando SharedPreferences. '
            'As informações permanecem salvas mesmo após fechar o aplicativo.',
          ),
          const SizedBox(height: 16),
          _secao(color, 'Tema'),
          const Text(
            'O aplicativo suporta tema claro e tema escuro. A alternância pode ser feita a qualquer momento '
            'pelo ícone na barra superior.',
          ),
          const SizedBox(height: 24),
          const Center(
            child: Text('IFPR – Campus Paranaguá', style: TextStyle(color: Colors.grey, fontSize: 13)),
          ),
        ],
      ),
    );
  }

  Widget _secao(Color color, String titulo) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(titulo, style: TextStyle(fontWeight: FontWeight.bold, color: color, fontSize: 15)),
    );
  }
}
