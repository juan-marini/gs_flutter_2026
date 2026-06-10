import 'package:flutter/material.dart';

class LeituraNdvi {
  final String id;
  final String fazendaId;
  final String area;
  final DateTime data;
  final double valor;

  const LeituraNdvi({
    required this.id,
    required this.fazendaId,
    required this.area,
    required this.data,
    required this.valor,
  });

  String get classificacao {
    if (valor >= 0.6) return 'Vegetação densa e saudável';
    if (valor >= 0.4) return 'Vegetação moderada';
    if (valor >= 0.2) return 'Vegetação esparsa';
    return 'Solo exposto / sem vegetação';
  }

  Color get cor {
    if (valor >= 0.6) return const Color(0xFF2E7D32);
    if (valor >= 0.4) return const Color(0xFF8BC34A);
    if (valor >= 0.2) return const Color(0xFFF57F17);
    return const Color(0xFFD32F2F);
  }
}
