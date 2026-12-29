import 'package:material_ui/material_ui.dart';

import '../config/app_config.dart';
import '../theme/app_theme.dart';
import '../widgets/app_logo.dart';
import '../widgets/scheme_illustration.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key, required this.onGetStarted});

  final VoidCallback onGetStarted;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkGreen,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    const AppLogo(size: 52, inverted: true),
                    const SizedBox(width: 14),
                    const Wordmark(inverted: true, fontSize: 26),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.paleGreen.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'For every citizen',
                        style: TextStyle(color: AppColors.paleGreen, fontSize: 12, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                const SchemeComparisonIllustration(),
                const SizedBox(height: 18),
                Text(
                  'Government schemes,\nmade simple to compare.',
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        color: AppColors.white,
                        fontWeight: FontWeight.w800,
                        height: 1.2,
                      ),
                ),
                const SizedBox(height: 14),
                Text(
                  AppConfig.description,
                  style: const TextStyle(
                    color: AppColors.paleGreen,
                    fontSize: 16,
                    height: 1.55,
                  ),
                ),
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: onGetStarted,
                    icon: const Icon(Icons.arrow_forward_rounded),
                    label: const Text('Get Started'),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.white,
                      foregroundColor: AppColors.darkGreen,
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                const Center(child: AppMeta(inverted: true)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
