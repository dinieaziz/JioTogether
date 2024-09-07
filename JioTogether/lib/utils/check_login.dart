import 'package:shared_preferences/shared_preferences.dart';

Future<String?> isLoggedIn() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  String? userId = prefs.getString('userid');
  return userId;
}
