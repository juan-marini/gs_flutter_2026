import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _paginaAtual = 0;

  static const List<_DadosPagina> _paginas = [
    _DadosPagina(
      icone: Icons.satellite_alt,
      titulo: 'Monitoramento via Satélite',
      descricao:
          'O FarmEye usa imagens do satélite Sentinel-2 da ESA para monitorar suas lavouras em tempo real, detectando mudanças antes que se tornem um problema visível no campo.',
    ),
    _DadosPagina(
      icone: Icons.bar_chart,
      titulo: 'NDVI por Área',
      descricao:
          'Calculamos o Índice de Vegetação por Diferença Normalizada (NDVI) para cada área da sua propriedade, identificando com precisão o estado de cada lavoura monitorada.',
    ),
    _DadosPagina(
      icone: Icons.notifications_active,
      titulo: 'Alertas Inteligentes',
      descricao:
          'Nossa IA detecta anomalias na vegetação antes do dano visível e envia alertas automáticos para você agir preventivamente e preservar toda a sua colheita.',
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _avancar() {
    if (_paginaAtual < _paginas.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.of(context).pushReplacementNamed('/home');
    }
  }

  void _voltar() {
    if (_paginaAtual > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    }
  }

  void _pular() {
    Navigator.of(context).pushReplacementNamed('/home');
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final ehUltima = _paginaAtual == _paginas.length - 1;
    final ehPrimeira = _paginaAtual == 0;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(0, 8, 16, 0),
                child: TextButton(
                  onPressed: _pular,
                  child: Text(
                    'Pular',
                    style: TextStyle(color: colorScheme.onSurfaceVariant),
                  ),
                ),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) => setState(() => _paginaAtual = index),
                itemCount: _paginas.length,
                itemBuilder: (context, index) {
                  return _ConteudoPagina(dados: _paginas[index]);
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_paginas.length, (index) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: _paginaAtual == index ? 22 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _paginaAtual == index
                        ? colorScheme.primary
                        : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(4),
                  ),
                );
              }),
            ),
            const SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: ehPrimeira ? null : _voltar,
                      child: const Text('Voltar'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: FilledButton(
                      onPressed: _avancar,
                      child: Text(ehUltima ? 'Começar' : 'Avançar'),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
          ],
        ),
      ),
    );
  }
}

class _DadosPagina {
  final IconData icone;
  final String titulo;
  final String descricao;

  const _DadosPagina({
    required this.icone,
    required this.titulo,
    required this.descricao,
  });
}

class _ConteudoPagina extends StatelessWidget {
  final _DadosPagina dados;

  const _ConteudoPagina({required this.dados});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 36),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 130,
            height: 130,
            decoration: BoxDecoration(
              color: colorScheme.primary.withValues(alpha:0.1),
              shape: BoxShape.circle,
              border: Border.all(
                color: colorScheme.primary.withValues(alpha:0.3),
                width: 2,
              ),
            ),
            child: Icon(dados.icone, size: 64, color: colorScheme.primary),
          ),
          const SizedBox(height: 36),
          Text(
            dados.titulo,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            dados.descricao,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: colorScheme.onSurfaceVariant,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
