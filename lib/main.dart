import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/splash_screen.dart';
import 'screens/onboarding_animation_screen.dart';
import 'screens/chat_screen.dart';
import 'providers/chat_provider.dart';
import 'services/ollama_service.dart';

void main() async {
  // Ensure Flutter bindings are initialized
  WidgetsFlutterBinding.ensureInitialized();
  
  final ollamaService = OllamaService();
  final chatProvider = ChatProvider(ollamaService);
  
  // Initialize the provider BEFORE running the app
  await chatProvider.init();

  runApp(
    ChangeNotifierProvider.value(
      value: chatProvider,
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/onboarding': (context) => const OnboardingAnimationScreen(),
        '/chat': (context) => const ChatScreen(),
      },
    );
  }
}