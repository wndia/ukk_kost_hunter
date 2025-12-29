import 'package:shared_preferences/shared_preferences.dart';

class LoginUser {
  String? email;
  String? password; 
  String? token;

  LoginUser({
    this.email,
    this.password,
    this.token,
  });

  Future saveToPrefs() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString("email", email ?? "");
    prefs.setString("password", password ?? "");
    prefs.setString("token", token ?? "");
  }

  static Future<LoginUser> getUserLogin() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return LoginUser(
      email: prefs.getString("email"),
      password: prefs.getString("password"),
      token: prefs.getString("token"),
    );
  }
}
