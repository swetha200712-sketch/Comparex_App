import 'package:material_ui/material_ui.dart';

class CompareScreen extends StatelessWidget {
  const CompareScreen({super.key, required this.onBrowseSchemes});

  final VoidCallback onBrowseSchemes;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Compare schemes')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('Your profile', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          const Text('Answer a few questions to rank schemes against your details.'),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: onBrowseSchemes,
            icon: const Icon(Icons.account_balance_outlined),
            label: const Text('Browse all schemes'),
          ),
        ],
      ),
    );
  }
}
