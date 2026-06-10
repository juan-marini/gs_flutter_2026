import 'package:flutter/material.dart';

class FiltroChips extends StatelessWidget {
  final List<String> opcoes;
  final String? selecionado;
  final ValueChanged<String?> onSelecionado;

  const FiltroChips({
    super.key,
    required this.opcoes,
    required this.selecionado,
    required this.onSelecionado,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return SizedBox(
      height: 42,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: const Text('Todos'),
              selected: selecionado == null,
              onSelected: (_) => onSelecionado(null),
              selectedColor: colorScheme.primary.withValues(alpha:0.2),
              checkmarkColor: colorScheme.primary,
            ),
          ),
          ...opcoes.map(
            (opcao) => Padding(
              padding: const EdgeInsets.only(right: 8),
              child: FilterChip(
                label: Text(opcao),
                selected: selecionado == opcao,
                onSelected: (_) => onSelecionado(opcao),
                selectedColor: colorScheme.primary.withValues(alpha:0.2),
                checkmarkColor: colorScheme.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
