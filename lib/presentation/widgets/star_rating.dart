import 'package:flutter/material.dart';

class StarRating extends StatelessWidget {
  final int valor;
  final ValueChanged<int> onChanged;

  const StarRating({super.key, required this.valor, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        final estrela = i + 1;
        return GestureDetector(
          onTap: () => onChanged(estrela),
          child: Icon(
            i < valor ? Icons.star : Icons.star_border,
            color: color,
            size: 28,
          ),
        );
      }),
    );
  }
}
