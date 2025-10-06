import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/theme_provider.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeNotifierProvider);
    final notifier = ref.read(themeNotifierProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SwitchListTile(
              title: const Text('Dark Mode'),
              value: theme.isDarkMode,
              onChanged: notifier.toggleTheme,
            ),
            const SizedBox(height: 20),
            const Text('Font Size'),
            Slider(
              value: theme.fontSize,
              min: 12,
              max: 24,
              divisions: 6,
              label: theme.fontSize.toStringAsFixed(0),
              onChanged: notifier.changeFontSize,
            ),
          ],
        ),
      ),
    );
  }
}
