import 'dart:math';
import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/fazenda.dart';
import '../widgets/farm_app_bar.dart';
import '../widgets/fazenda_card.dart';
import '../widgets/filtro_chips.dart';
import 'fazenda_detalhe_screen.dart';

class FazendasScreen extends StatefulWidget {
  const FazendasScreen({super.key});

  @override
  State<FazendasScreen> createState() => _FazendasScreenState();
}

class _FazendasScreenState extends State<FazendasScreen> {
  late List<Fazenda> _fazendas;
  String? _filtroSelecionado;

  static const List<String> _culturas = [
    'Soja',
    'Milho',
    'Algodão',
    'Café',
    'Cana-de-açúcar',
  ];

  @override
  void initState() {
    super.initState();
    _fazendas = getAllFazendas();
  }

  List<Fazenda> get _fazendasFiltradas {
    if (_filtroSelecionado == null) return _fazendas;
    return _fazendas.where((f) => f.cultura == _filtroSelecionado).toList();
  }

  void _atualizarLeituras() {
    final random = Random();
    setState(() {
      _fazendas = _fazendas.map((f) {
        final variacao = (random.nextDouble() - 0.5) * 0.08;
        final novoNdvi = (f.ndviMedio + variacao).clamp(0.1, 0.95);
        return f.copyWith(
          ndviMedio: double.parse(novoNdvi.toStringAsFixed(2)),
        );
      }).toList();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Leituras atualizadas via satélite Sentinel-2 ✓'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtradas = _fazendasFiltradas;
    final tema = Theme.of(context);

    return Scaffold(
      appBar: FarmAppBar(
        title: 'Fazendas',
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: _atualizarLeituras,
            tooltip: 'Atualizar leituras via satélite',
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: FiltroChips(
              opcoes: _culturas,
              selecionado: _filtroSelecionado,
              onSelecionado: (value) {
                setState(() => _filtroSelecionado = value);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: Text(
              '${filtradas.length} ${filtradas.length == 1 ? 'fazenda encontrada' : 'fazendas encontradas'}',
              style: tema.textTheme.bodySmall?.copyWith(
                color: tema.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(
            child: filtradas.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.agriculture, size: 48, color: Colors.grey),
                        SizedBox(height: 8),
                        Text('Nenhuma fazenda encontrada'),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                    itemCount: filtradas.length,
                    itemBuilder: (context, index) {
                      final fazenda = filtradas[index];
                      return FazendaCard(
                        fazenda: fazenda,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  FazendaDetalheScreen(fazenda: fazenda),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
