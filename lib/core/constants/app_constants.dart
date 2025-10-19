// lib/core/constants/app_constants.dart
class AppConstants {
  // Supabase Configuration
  static const String supabaseUrl = 'https://kagaeqrzqrnremqhbvkk.supabase.co';
  static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImthZ2FlcXJ6cXJucmVtcWhidmtrIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTk3MzMwMjIsImV4cCI6MjA3NTMwOTAyMn0.XOP_Hy8bFOagq7DKTn1b9oNHixkFgVqyQQPxUYfD1NE';
  
  // App Info
  static const String appName = 'Company Portal';
  static const String companyLogo = 'assets/logo.png'; // Add your logo path
  
  // SharedPreferences Keys
  static const String themeModeKey = 'theme_mode';
  
  // Validation
  static const int minPasswordLength = 8;
  static const int minAge = 18;
  static const int maxAge = 100;
}