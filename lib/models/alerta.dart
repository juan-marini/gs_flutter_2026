import 'package:flutter/material.dart';

enum SeveridadeAlerta {
  baixa,
  media,
  alta;

  String get label {
    switch (this) {
      case baixa:
        return 'Baixa';
      case media:
        return 'Média';
      case alta:
        return 'Alta';
    }
  }

  Color get cor {
    switch (this) {
      case baixa:
        return const Color(0xFF0097A7);
      case media:
        return const Color(0xFFF57F17);
      case alta:
        return const Color(0xFFD32F2F);
    }
  }

  IconData get icone {
    switch (this) {
      case baixa:
        return Icons.info_outline;
      case media:
        return Icons.warning_amber_rounded;
      case alta:
        return Icons.error_outline;
    }
  }
}

class Alerta {
  final String id;
  final String fazendaNome;
  final String area;
  final String titulo;
  final String descricao;
  final SeveridadeAlerta severidade;
  final DateTime data;
  bool resolvido;

  Alerta({
    required this.id,
    required this.fazendaNome,
    required this.area,
    required this.titulo,
    required this.descricao,
    required this.severidade,
    required this.data,
    this.resolvido = false,
  });
}
