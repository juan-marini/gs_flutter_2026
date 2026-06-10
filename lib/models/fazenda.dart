import 'package:flutter/material.dart';

enum StatusFazenda {
  saudavel,
  atencao,
  critico;

  static StatusFazenda fromNdvi(double ndvi) {
    if (ndvi >= 0.6) return StatusFazenda.saudavel;
    if (ndvi >= 0.4) return StatusFazenda.atencao;
    return StatusFazenda.critico;
  }

  String get label {
    switch (this) {
      case saudavel:
        return 'Saudável';
      case atencao:
        return 'Atenção';
      case critico:
        return 'Crítico';
    }
  }

  Color get cor {
    switch (this) {
      case saudavel:
        return const Color(0xFF2E7D32);
      case atencao:
        return const Color(0xFFF57F17);
      case critico:
        return const Color(0xFFD32F2F);
    }
  }

  IconData get icone {
    switch (this) {
      case saudavel:
        return Icons.check_circle;
      case atencao:
        return Icons.warning_amber_rounded;
      case critico:
        return Icons.error;
    }
  }
}

class Fazenda {
  final String id;
  final String nome;
  final String produtor;
  final String municipio;
  final String uf;
  final double areaHectares;
  final String cultura;
  final double ndviMedio;
  final List<String> areas;

  const Fazenda({
    required this.id,
    required this.nome,
    required this.produtor,
    required this.municipio,
    required this.uf,
    required this.areaHectares,
    required this.cultura,
    required this.ndviMedio,
    required this.areas,
  });

  StatusFazenda get status => StatusFazenda.fromNdvi(ndviMedio);

  Fazenda copyWith({double? ndviMedio}) {
    return Fazenda(
      id: id,
      nome: nome,
      produtor: produtor,
      municipio: municipio,
      uf: uf,
      areaHectares: areaHectares,
      cultura: cultura,
      ndviMedio: ndviMedio ?? this.ndviMedio,
      areas: areas,
    );
  }
}
