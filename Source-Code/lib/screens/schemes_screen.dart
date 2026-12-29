import 'package:material_ui/material_ui.dart';

class SchemesScreen extends StatelessWidget {
  const SchemesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scheme catalogue')),
      body: const Center(child: Text('Browse curated government schemes.')),
    );
  }
}
