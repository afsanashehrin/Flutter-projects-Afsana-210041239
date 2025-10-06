import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'pages/home_page.dart';
import 'pages/add_note_page.dart';
import 'pages/settings_page.dart';
import 'providers/theme_provider.dart';

void main() {
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  MyApp({super.key});

  final GoRouter _router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => const HomePage()),
      GoRoute(path: '/add', builder: (context, state) => const AddNotePage()),
      GoRoute(path: '/settings', builder: (context, state) => const SettingsPage()),
    ],
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeNotifierProvider);

    return MaterialApp.router(
      title: 'Note Taking App',
      debugShowCheckedModeBanner: false,
      theme: FlexThemeData.light(
        scheme: FlexScheme.blue,
        surfaceMode: FlexSurfaceMode.highScaffoldLowSurface,
        blendLevel: 20,
        appBarStyle: FlexAppBarStyle.primary,
        subThemesData: const FlexSubThemesData(
          inputDecoratorRadius: 12,
          inputDecoratorBorderType: FlexInputBorderType.outline,
        ),
        textTheme: TextTheme(
          bodyMedium: TextStyle(fontSize: theme.fontSize, color: Colors.black),
        ),
      ),
      darkTheme: FlexThemeData.dark(
        scheme: FlexScheme.blue,
        surfaceMode: FlexSurfaceMode.highScaffoldLowSurface,
        blendLevel: 15,
        appBarStyle: FlexAppBarStyle.surface,
        subThemesData: const FlexSubThemesData(
          inputDecoratorRadius: 12,
          inputDecoratorBorderType: FlexInputBorderType.outline,
        ),
        textTheme: TextTheme(
          bodyMedium: TextStyle(fontSize: theme.fontSize, color: Colors.white),
        ),
      ),
      themeMode: theme.isDarkMode ? ThemeMode.dark : ThemeMode.light,
      routerConfig: _router,
    );
  }
}
