import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/fazenda.dart';
import '../widgets/farm_app_bar.dart';
import '../widgets/stat_card.dart';
import '../theme/app_colors.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final fazendas = getAllFazendas();
    final alertas = getAllAlertas();

    final alertasAbertos = alertas.where((a) => !a.resolvido).length;
    final areaTotal = fazendas.fold(0.0, (sum, f) => sum + f.areaHectares);
    final ndviGeral = fazendas.isEmpty
        ? 0.0
        : fazendas.fold(0.0, (sum, f) => sum + f.ndviMedio) / fazendas.length;

    final saudaveis =
        fazendas.where((f) => f.status == StatusFazenda.saudavel).length;
    final atencao =
        fazendas.where((f) => f.status == StatusFazenda.atencao).length;
    final criticos =
        fazendas.where((f) => f.status == StatusFazenda.critico).length;

    return Scaffold(
      appBar: const FarmAppBar(title: 'FarmEye — Dashboard'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Visão Geral',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.5,
              children: [
                StatCard(
                  titulo: 'Fazendas',
                  valor: '${fazendas.length}',
                  icone: Icons.agriculture,
                  cor: AppColors.primaryGreen,
                ),
                StatCard(
                  titulo: 'Área Total',
                  valor: '${areaTotal.toStringAsFixed(0)} ha',
                  icone: Icons.straighten,
                  cor: AppColors.secondaryCyan,
                ),
                StatCard(
                  titulo: 'NDVI Médio',
                  valor: ndviGeral.toStringAsFixed(2),
                  subtitulo: _ndviLabel(ndviGeral),
                  icone: Icons.satellite_alt,
                  cor: _ndviCor(ndviGeral),
                ),
                StatCard(
                  titulo: 'Alertas Abertos',
                  valor: '$alertasAbertos',
                  icone: Icons.notifications_active,
                  cor: alertasAbertos > 0
                      ? const Color(0xFFD32F2F)
                      : AppColors.primaryGreen,
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              'Status das Lavouras',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 10),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _BarraStatus(
                      label: 'Saudável',
                      count: saudaveis,
                      total: fazendas.length,
                      cor: AppColors.ndviAlto,
                    ),
                    const SizedBox(height: 12),
                    _BarraStatus(
                      label: 'Atenção',
                      count: atencao,
                      total: fazendas.length,
                      cor: AppColors.ndviBaixo,
                    ),
                    const SizedBox(height: 12),
                    _BarraStatus(
                      label: 'Crítico',
                      count: criticos,
                      total: fazendas.length,
                      cor: AppColors.ndviCritico,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Card(
              color: AppColors.primaryGreen.withValues(alpha:0.07),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.info_outline,
                          color: AppColors.primaryGreen,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'O que é NDVI?',
                          style:
                              Theme.of(context).textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primaryGreen,
                                  ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'O Índice de Vegetação por Diferença Normalizada (NDVI) mede a saúde da vegetação usando imagens de satélite. Valores próximos a 1,0 indicam vegetação densa e saudável. Valores negativos indicam água, neve ou solo exposto.',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            height: 1.5,
                          ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: const [
                        _LegendaNdvi(
                          cor: AppColors.ndviAlto,
                          faixa: '≥ 0.6',
                          descricao: 'Saudável',
                        ),
                        _LegendaNdvi(
                          cor: AppColors.ndviModerado,
                          faixa: '≥ 0.4',
                          descricao: 'Moderado',
                        ),
                        _LegendaNdvi(
                          cor: AppColors.ndviBaixo,
                          faixa: '≥ 0.2',
                          descricao: 'Esparso',
                        ),
                        _LegendaNdvi(
                          cor: AppColors.ndviCritico,
                          faixa: '< 0.2',
                          descricao: 'Crítico',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _ndviLabel(double ndvi) {
    if (ndvi >= 0.6) return 'Vegetação saudável';
    if (ndvi >= 0.4) return 'Vegetação moderada';
    return 'Atenção necessária';
  }

  Color _ndviCor(double ndvi) {
    if (ndvi >= 0.6) return AppColors.ndviAlto;
    if (ndvi >= 0.4) return AppColors.ndviModerado;
    return AppColors.ndviBaixo;
  }
}

class _BarraStatus extends StatelessWidget {
  final String label;
  final int count;
  final int total;
  final Color cor;

  const _BarraStatus({
    required this.label,
    required this.count,
    required this.total,
    required this.cor,
  });

  @override
  Widget build(BuildContext context) {
    final ratio = total == 0 ? 0.0 : count / total;
    return Row(
      children: [
        SizedBox(
          width: 72,
          child: Text(label, style: Theme.of(context).textTheme.bodySmall),
        ),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: ratio,
              backgroundColor: Colors.grey.shade200,
              color: cor,
              minHeight: 12,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          '$count',
          style: TextStyle(
            color: cor,
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}

class _LegendaNdvi extends StatelessWidget {
  final Color cor;
  final String faixa;
  final String descricao;

  const _LegendaNdvi({
    required this.cor,
    required this.faixa,
    required this.descricao,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(color: cor, shape: BoxShape.circle),
        ),
        const SizedBox(height: 4),
        Text(
          faixa,
          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
        ),
        Text(
          descricao,
          style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
        ),
      ],
    );
  }
}
