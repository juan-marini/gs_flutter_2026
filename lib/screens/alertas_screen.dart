import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/alerta.dart';
import '../widgets/farm_app_bar.dart';
import '../widgets/alerta_card.dart';
import '../widgets/filtro_chips.dart';

class AlertasScreen extends StatefulWidget {
  const AlertasScreen({super.key});

  @override
  State<AlertasScreen> createState() => _AlertasScreenState();
}

class _AlertasScreenState extends State<AlertasScreen> {
  late List<Alerta> _alertas;
  String? _filtroSelecionado;

  @override
  void initState() {
    super.initState();
    _alertas = getAllAlertas();
  }

  List<Alerta> get _alertasFiltrados {
    if (_filtroSelecionado == null) return _alertas;
    if (_filtroSelecionado == 'Resolvidos') {
      return _alertas.where((a) => a.resolvido).toList();
    }
    return _alertas
        .where((a) => a.severidade.label == _filtroSelecionado && !a.resolvido)
        .toList();
  }

  void _resolverAlerta(Alerta alerta) {
    setState(() {
      alerta.resolvido = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final filtrados = _alertasFiltrados;
    final abertos = _alertas.where((a) => !a.resolvido).length;
    final tema = Theme.of(context);

    return Scaffold(
      appBar: FarmAppBar(
        title: 'Alertas',
        actions: [
          if (abertos > 0)
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.red.shade700,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '$abertos',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: FiltroChips(
              opcoes: const ['Alta', 'Média', 'Baixa', 'Resolvidos'],
              selecionado: _filtroSelecionado,
              onSelecionado: (value) {
                setState(() => _filtroSelecionado = value);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: Text(
              '${filtrados.length} ${filtrados.length == 1 ? 'alerta' : 'alertas'}',
              style: tema.textTheme.bodySmall?.copyWith(
                color: tema.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(
            child: filtrados.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.check_circle_outline,
                          size: 48,
                          color: Colors.grey,
                        ),
                        SizedBox(height: 8),
                        Text('Nenhum alerta encontrado'),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                    itemCount: filtrados.length,
                    itemBuilder: (context, index) {
                      final alerta = filtrados[index];
                      return AlertaCard(
                        alerta: alerta,
                        onResolver: () => _resolverAlerta(alerta),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
