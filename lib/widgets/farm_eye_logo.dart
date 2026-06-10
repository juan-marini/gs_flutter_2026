import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class FarmEyeLogo extends StatelessWidget {
  final double size;
  final bool showText;
  final Color? textColor;

  const FarmEyeLogo({
    super.key,
    this.size = 80,
    this.showText = true,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final cor = textColor ?? AppColors.primaryGreen;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: AppColors.primaryGreen,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.secondaryCyan, width: size * 0.04),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryGreen.withValues(alpha:0.3),
                blurRadius: size * 0.2,
                spreadRadius: size * 0.05,
              ),
            ],
          ),
          child: Icon(
            Icons.satellite_alt,
            color: Colors.white,
            size: size * 0.5,
          ),
        ),
        if (showText) ...[
          SizedBox(height: size * 0.12),
          Text(
            'FarmEye',
            style: TextStyle(
              fontSize: size * 0.28,
              fontWeight: FontWeight.bold,
              color: cor,
              letterSpacing: 3,
            ),
          ),
        ],
      ],
    );
  }
}
