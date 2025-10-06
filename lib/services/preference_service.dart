import 'package:shared_preferences/shared_preferences.dart';

class PreferenceService {
  static Future<SharedPreferences> getPrefs() async {
    return await SharedPreferences.getInstance();
  }
}
