import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class SchemeComparisonIllustration extends StatelessWidget {
  const SchemeComparisonIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 210,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 12,
            left: 24,
            child: _DecorCircle(size: 92, color: AppColors.paleGreen.withValues(alpha: 0.8)),
          ),
          Positioned(
            bottom: 10,
            right: 18,
            child: _DecorCircle(size: 66, color: AppColors.leafGreen.withValues(alpha: 0.16)),
          ),
          Positioned(
            left: 10,
            top: 28,
            child: _SchemeMiniCard(
              title: 'Scheme A',
              subtitle: 'Eligible',
              icon: Icons.verified_outlined,
              rotate: -0.06,
              highlighted: false,
            ),
          ),
          Positioned(
            right: 10,
            top: 62,
            child: _SchemeMiniCard(
              title: 'Scheme B',
              subtitle: 'Best match',
              icon: Icons.auto_awesome_outlined,
              rotate: 0.06,
              highlighted: true,
            ),
          ),
          const Positioned(
            left: 0,
            right: 0,
            bottom: 10,
            child: Center(
              child: _CompareBadge(),
            ),
          ),
        ],
      ),
    );
  }
}

class _DecorCircle extends StatelessWidget {
  const _DecorCircle({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(width: size, height: size, decoration: BoxDecoration(color: color, shape: BoxShape.circle));
  }
}

class _SchemeMiniCard extends StatelessWidget {
  const _SchemeMiniCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.rotate,
    required this.highlighted,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final double rotate;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: rotate,
      child: Container(
        width: 158,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: highlighted ? AppColors.darkGreen : AppColors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: AppColors.darkGreen.withValues(alpha: 0.12),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Icon(icon, size: 20, color: highlighted ? AppColors.paleGreen : AppColors.darkGreen),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                      color: highlighted ? AppColors.white : AppColors.ink,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              height: 8,
              width: 110,
              decoration: BoxDecoration(
                color: highlighted ? AppColors.paleGreen.withValues(alpha: 0.45) : AppColors.paleGreen,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(height: 8),
            Container(
              height: 8,
              width: 78,
              decoration: BoxDecoration(
                color: highlighted ? AppColors.paleGreen.withValues(alpha: 0.3) : AppColors.paleGreen,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: highlighted ? AppColors.paleGreen : AppColors.forestGreen,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CompareBadge extends StatelessWidget {
  const _CompareBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.leafGreen,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(color: AppColors.darkGreen.withValues(alpha: 0.2), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.compare_arrows_rounded, size: 18, color: AppColors.white),
          SizedBox(width: 8),
          Text(
            'Compare side by side',
            style: TextStyle(color: AppColors.white, fontSize: 13, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
