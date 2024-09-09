import 'package:shared_preferences/shared_preferences.dart';

Future<String?> getUserId() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  String? userId = prefs.getString('userid');
  return userId;
}

Future<void> setUserId(String userId) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  prefs.setString('userid', userId);
}

Future<void> removePref() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  prefs.remove('userid');
}
