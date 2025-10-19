// lib/features/settings/presentation/screens/settings_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../providers/theme_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final themeMode = ref.watch(appThemeModeProvider);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Theme Section
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.palette,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'Appearance',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Choose your preferred theme',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurface.withOpacity(0.6),
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  // Light Theme
                  RadioListTile<ThemeMode>(
                    title: const Text('Light Theme'),
                    subtitle: const Text('Use light colors'),
                    secondary: const Icon(Icons.light_mode),
                    value: ThemeMode.light,
                    groupValue: themeMode,
                    onChanged: (ThemeMode? value) {
                      if (value != null) {
                        ref.read(appThemeModeProvider.notifier).setThemeMode(value);
                      }
                    },
                  ),
                  
                  // Dark Theme
                  RadioListTile<ThemeMode>(
                    title: const Text('Dark Theme'),
                    subtitle: const Text('Use dark colors'),
                    secondary: const Icon(Icons.dark_mode),
                    value: ThemeMode.dark,
                    groupValue: themeMode,
                    onChanged: (ThemeMode? value) {
                      if (value != null) {
                        ref.read(appThemeModeProvider.notifier).setThemeMode(value);
                      }
                    },
                  ),
                  
                  // System Theme
                  RadioListTile<ThemeMode>(
                    title: const Text('System Theme'),
                    subtitle: const Text('Follow system settings'),
                    secondary: const Icon(Icons.settings_suggest),
                    value: ThemeMode.system,
                    groupValue: themeMode,
                    onChanged: (ThemeMode? value) {
                      if (value != null) {
                        ref.read(appThemeModeProvider.notifier).setThemeMode(value);
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 16),
          
          // App Info Section
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.info,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'About',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ListTile(
                    leading: const Icon(Icons.business),
                    title: const Text('Company Portal'),
                    subtitle: const Text('Version 1.0.0'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}