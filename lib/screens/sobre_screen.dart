import 'package:flutter/material.dart';
import '../widgets/farm_app_bar.dart';
import '../widgets/farm_eye_logo.dart';
import '../theme/app_colors.dart';

class SobreScreen extends StatelessWidget {
  const SobreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: const FarmAppBar(title: 'Sobre o FarmEye'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const FarmEyeLogo(size: 80),
            const SizedBox(height: 20),
            Text(
              'FarmEye',
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.primaryGreen,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Plataforma de Agricultura de Precisão',
              style: theme.textTheme.bodyLarge?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            _CardSecao(
              titulo: 'Sobre o Projeto',
              conteudo:
                  'O FarmEye é uma plataforma de agricultura de precisão que utiliza imagens do satélite Sentinel-2 (ESA) para calcular o NDVI de cada área de uma propriedade rural. Uma camada de Inteligência Artificial detecta anomalias antes do dano visível e gera alertas automáticos para o produtor tomar decisões preventivas.',
            ),
            const SizedBox(height: 12),
            _CardSecao(
              titulo: 'Tema — Global Solution FIAP 2026',
              conteudo:
                  'Este projeto aborda o tema da Indústria Espacial e Economia Espacial, alinhado com os Objetivos de Desenvolvimento Sustentável da ONU:\n\n• ODS 2 — Fome Zero e Agricultura Sustentável\n• ODS 9 — Indústria, Inovação e Infraestrutura\n• ODS 13 — Ação Contra a Mudança Global do Clima',
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Equipe',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Divider(),
                    const _LinhaEquipe(nome: 'Juan Marini', rm: 'RM 556678'),
                    const _LinhaEquipe(nome: 'Samuel Okuma', rm: 'RM 555370'),
                    const _LinhaEquipe(nome: 'Arthur Menon', rm: 'RM 555918'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Tecnologias',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Divider(),
                    const _LinhaTecnologia(
                      icone: Icons.satellite_alt,
                      label: 'Satélite Sentinel-2 (ESA / Copernicus)',
                    ),
                    const _LinhaTecnologia(
                      icone: Icons.bar_chart,
                      label: 'NDVI — Índice de Vegetação por Diferença Normalizada',
                    ),
                    const _LinhaTecnologia(
                      icone: Icons.psychology,
                      label: 'Inteligência Artificial para detecção de anomalias',
                    ),
                    const _LinhaTecnologia(
                      icone: Icons.phone_android,
                      label: 'Flutter — Cross Platform Mobile Development',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'FIAP — Faculdade de Informática e Administração Paulista\nDisciplina: Cross Platform Mobile Development\nProf. Heider Oliveira',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CardSecao extends StatelessWidget {
  final String titulo;
  final String conteudo;

  const _CardSecao({required this.titulo, required this.conteudo});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              titulo,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const Divider(),
            Text(
              conteudo,
              style: theme.textTheme.bodySmall?.copyWith(height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}

class _LinhaEquipe extends StatelessWidget {
  final String nome;
  final String rm;

  const _LinhaEquipe({required this.nome, required this.rm});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          const Icon(Icons.person_outline, size: 18),
          const SizedBox(width: 8),
          Text(nome, style: const TextStyle(fontWeight: FontWeight.w500)),
          const Spacer(),
          Text(rm, style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
        ],
      ),
    );
  }
}

class _LinhaTecnologia extends StatelessWidget {
  final IconData icone;
  final String label;

  const _LinhaTecnologia({required this.icone, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Icon(icone, size: 16, color: AppColors.primaryGreen),
          const SizedBox(width: 8),
          Expanded(
            child: Text(label, style: Theme.of(context).textTheme.bodySmall),
          ),
        ],
      ),
    );
  }
}
