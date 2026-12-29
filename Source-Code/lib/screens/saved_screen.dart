import 'package:material_ui/material_ui.dart';

import '../providers/app_state.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = AppScope.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Saved')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.bookmark_border, size: 48),
              const SizedBox(height: 12),
              Text(
                'Saved schemes and comparisons appear here.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => appState.setTab(2),
                child: const Text('Browse Schemes'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
