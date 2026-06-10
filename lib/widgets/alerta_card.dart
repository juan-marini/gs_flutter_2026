import 'package:flutter/material.dart';
import '../models/alerta.dart';

class AlertaCard extends StatelessWidget {
  final Alerta alerta;
  final VoidCallback onResolver;

  const AlertaCard({super.key, required this.alerta, required this.onResolver});

  String _formatarData(DateTime data) {
    return '${data.day.toString().padLeft(2, '0')}/${data.month.toString().padLeft(2, '0')}/${data.year}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final sev = alerta.severidade;
    final corAtiva = alerta.resolvido ? Colors.grey : sev.cor;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Card(
        elevation: alerta.resolvido ? 0 : 2,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(sev.icone, color: corAtiva, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      alerta.titulo,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        decoration: alerta.resolvido ? TextDecoration.lineThrough : null,
                        color: alerta.resolvido ? Colors.grey : null,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: corAtiva.withValues(alpha:0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      alerta.resolvido ? 'Resolvido' : sev.label,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: corAtiva,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Icon(Icons.agriculture, size: 12, color: colorScheme.onSurfaceVariant),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      '${alerta.fazendaNome} — ${alerta.area}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(alerta.descricao, style: theme.textTheme.bodySmall),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.calendar_today, size: 12, color: colorScheme.onSurfaceVariant),
                      const SizedBox(width: 4),
                      Text(
                        _formatarData(alerta.data),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  if (!alerta.resolvido)
                    TextButton.icon(
                      onPressed: onResolver,
                      icon: const Icon(Icons.check_circle_outline, size: 16),
                      label: const Text('Marcar resolvido'),
                      style: TextButton.styleFrom(
                        foregroundColor: const Color(0xFF2E7D32),
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
