import 'package:material_ui/material_ui.dart';

import '../models/scheme.dart';

class SchemeCard extends StatelessWidget {
  const SchemeCard({
    super.key,
    required this.scheme,
    this.onTap,
    this.trailing,
  });

  final Scheme scheme;
  final VoidCallback? onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(scheme.category.icon, color: colorScheme.onPrimaryContainer, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          scheme.name,
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, height: 1.3),
                        ),
                        const SizedBox(height: 6),
                        Chip(
                          label: Text(scheme.category.label),
                          labelStyle: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: colorScheme.onPrimaryContainer),
                          backgroundColor: colorScheme.primaryContainer,
                          visualDensity: VisualDensity.compact,
                        ),
                      ],
                    ),
                  ),
                  ?trailing,
                ],
              ),
              const SizedBox(height: 12),
              Text(
                scheme.shortDescription,
                style: TextStyle(fontSize: 14, height: 1.5, color: colorScheme.onSurfaceVariant),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
