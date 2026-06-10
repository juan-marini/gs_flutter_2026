import 'package:flutter/material.dart';

class NdviIndicator extends StatelessWidget {
  final double valor;
  final double width;

  const NdviIndicator({super.key, required this.valor, this.width = 100});

  Color get _cor {
    if (valor >= 0.6) return const Color(0xFF2E7D32);
    if (valor >= 0.4) return const Color(0xFF8BC34A);
    if (valor >= 0.2) return const Color(0xFFF57F17);
    return const Color(0xFFD32F2F);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: width,
          height: 8,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: valor.clamp(0.0, 1.0),
              backgroundColor: Colors.grey.shade300,
              color: _cor,
              minHeight: 8,
            ),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          valor.toStringAsFixed(2),
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: _cor,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
