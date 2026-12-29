import 'package:material_ui/material_ui.dart';

import '../config/app_config.dart';
import '../data/scheme_catalog.dart';
import '../providers/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/app_logo.dart';
import '../widgets/scheme_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onCompare,
    required this.onBrowseSchemes,
    required this.onOpenSaved,
    required this.onOpenProfile,
  });

  final VoidCallback onCompare;
  final VoidCallback onBrowseSchemes;
  final VoidCallback onOpenSaved;
  final VoidCallback onOpenProfile;

  @override
  Widget build(BuildContext context) {
    final appState = AppScope.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final featured = SchemeCatalog.schemes.where((s) => s.isFeatured).take(3).toList();

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const AppLogo(size: 38, inverted: true),
            const SizedBox(width: 10),
            const Wordmark(fontSize: 21),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Profile',
            onPressed: onOpenProfile,
            icon: const Icon(Icons.person_outline),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Text(
            'Welcome to Comparex',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          Text(
            'Know your schemes before you apply.',
            style: TextStyle(fontSize: 15, color: colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 18),
          TextField(
            onChanged: appState.setSearchQuery,
            onSubmitted: (_) => onBrowseSchemes(),
            decoration: InputDecoration(
              hintText: 'Search schemes, e.g. farmer, health, scholarship',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: IconButton(
                tooltip: 'Show results',
                onPressed: onBrowseSchemes,
                icon: const Icon(Icons.arrow_forward_rounded),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: AppColors.darkGreen,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.compare_arrows_rounded, color: AppColors.paleGreen, size: 30),
                const SizedBox(height: 12),
                const Text(
                  'Not sure which scheme fits?',
                  style: TextStyle(color: AppColors.white, fontSize: 20, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Enter your details and compare schemes side by side with clear eligibility and benefits.',
                  style: TextStyle(color: AppColors.paleGreen, fontSize: 14, height: 1.5),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: onCompare,
                    icon: const Icon(Icons.compare_arrows),
                    label: const Text('Compare Schemes'),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.white,
                      foregroundColor: AppColors.darkGreen,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Text('Quick Actions', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _QuickAction(
                  icon: Icons.account_balance_outlined,
                  label: 'All Schemes',
                  onTap: onBrowseSchemes,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _QuickAction(
                  icon: Icons.bookmark_border,
                  label: 'Saved',
                  onTap: onOpenSaved,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _QuickAction(
                  icon: Icons.person_outline,
                  label: 'Profile',
                  onTap: onOpenProfile,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: Text('Featured Government Schemes', style: Theme.of(context).textTheme.titleMedium),
              ),
              TextButton(onPressed: onBrowseSchemes, child: const Text('See all')),
            ],
          ),
          const SizedBox(height: 10),
          ...featured.map(
            (scheme) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SchemeCard(
                scheme: scheme,
                onTap: onBrowseSchemes,
                trailing: TextButton(
                  onPressed: onBrowseSchemes,
                  child: const Text('View Details'),
                ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Icon(Icons.info_outline, color: colorScheme.onPrimaryContainer),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'Sample data for guidance only. Verify details on official portals. ${AppConfig.disclaimer}',
                    style: TextStyle(fontSize: 12, height: 1.45),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Material(
      color: colorScheme.surfaceContainerLow,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
          child: Column(
            children: [
              Icon(icon, color: colorScheme.primary, size: 24),
              const SizedBox(height: 8),
              Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
            ],
          ),
        ),
      ),
    );
  }
}
