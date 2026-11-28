import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Logo sederhana LAPAKOS yang reusable untuk Splash Screen & header.
class LapakosLogo extends StatelessWidget {
  const LapakosLogo({
    super.key,
    this.size = 76,
    this.showWordmark = true,
  });

  final double size;
  final bool showWordmark;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(size * 0.28),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.28),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(
                Icons.storefront_rounded,
                size: size * 0.5,
                color: AppColors.white,
              ),
              Positioned(
                right: size * 0.16,
                top: size * 0.16,
                child: Container(
                  width: size * 0.18,
                  height: size * 0.18,
                  decoration: const BoxDecoration(
                    color: AppColors.secondary,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (showWordmark) ...[
          const SizedBox(height: 16),
          const Text(
            'LAPAKOS',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w900,
              letterSpacing: 2.2,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Lapaknya Anak Kos • Padang',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: AppColors.dark,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ],
    );
  }
}

