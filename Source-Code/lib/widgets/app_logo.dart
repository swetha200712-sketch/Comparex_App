import 'package:material_ui/material_ui.dart';

import '../config/app_config.dart';
import '../theme/app_theme.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 64, this.inverted = false});

  final double size;
  final bool inverted;

  @override
  Widget build(BuildContext context) {
    final background = inverted ? AppColors.white : AppColors.darkGreen;
    final foreground = inverted ? AppColors.darkGreen : AppColors.white;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(size * 0.28),
        boxShadow: [
          BoxShadow(
            color: AppColors.darkGreen.withValues(alpha: inverted ? 0.12 : 0.25),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(Icons.account_balance_rounded, size: size * 0.52, color: foreground),
          Positioned(
            right: size * 0.14,
            bottom: size * 0.14,
            child: Container(
              width: size * 0.28,
              height: size * 0.28,
              decoration: BoxDecoration(
                color: AppColors.leafGreen,
                shape: BoxShape.circle,
                border: Border.all(color: background, width: 2),
              ),
              child: Icon(Icons.check, size: size * 0.18, color: AppColors.white),
            ),
          ),
        ],
      ),
    );
  }
}

class Wordmark extends StatelessWidget {
  const Wordmark({super.key, this.inverted = false, this.fontSize = 30});

  final bool inverted;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final color = inverted ? AppColors.white : AppColors.darkGreen;
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: 'Compare',
            style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w800, color: color, letterSpacing: -0.6),
          ),
          TextSpan(
            text: 'x',
            style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w800, color: inverted ? AppColors.paleGreen : AppColors.leafGreen, letterSpacing: -0.6),
          ),
        ],
      ),
    );
  }
}

class AppMeta extends StatelessWidget {
  const AppMeta({super.key, this.inverted = false});

  final bool inverted;

  @override
  Widget build(BuildContext context) {
    final color = inverted ? AppColors.paleGreen : AppColors.mutedInk;
    return Text(
      'Offline guidance · ID ${AppConfig.appId}',
      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: color),
    );
  }
}
