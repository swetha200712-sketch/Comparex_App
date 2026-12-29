import 'package:material_ui/material_ui.dart';

import '../providers/app_state.dart';

class SchemesScreen extends StatelessWidget {
  const SchemesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = AppScope.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Schemes')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.account_balance_outlined, size: 48),
              const SizedBox(height: 12),
              Text(
                'Browse government schemes here.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => appState.setTab(1),
                child: const Text('Go to Compare'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
