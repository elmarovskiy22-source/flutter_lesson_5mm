import 'package:shared_preferences/shared_preferences.dart';

class OnBoardStorage {
  static const _hasSeenOnBoardKey = 'has_seen_on_board';

  static Future<bool> hasSeen() async {
    final preferences = await SharedPreferences.getInstance();
    return preferences.getBool(_hasSeenOnBoardKey) ?? false;
  }

  static Future<void> markSeen() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setBool(_hasSeenOnBoardKey, true);
  }
}
