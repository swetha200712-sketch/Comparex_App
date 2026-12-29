import 'package:material_ui/material_ui.dart';

import '../providers/app_state.dart';

class CompareScreen extends StatelessWidget {
  const CompareScreen({super.key, required this.onBrowseSchemes});

  final VoidCallback onBrowseSchemes;

  @override
  Widget build(BuildContext context) {
    final appState = AppScope.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Compare')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Compare government schemes', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 8),
                  const Text(
                    'Enter your details, then pick schemes to see eligibility, benefits, and documents side by side.',
                    style: TextStyle(fontSize: 14, height: 1.5),
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: onBrowseSchemes,
                    icon: const Icon(Icons.account_balance_outlined),
                    label: const Text('Browse Schemes'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () => appState.setTab(4),
            icon: const Icon(Icons.person_outline),
            label: const Text('Open Profile'),
          ),
        ],
      ),
    );
  }
}
