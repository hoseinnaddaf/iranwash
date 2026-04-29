import 'package:shared_preferences/shared_preferences.dart';
import '../../locator.dart';

class PrefsOperator {
  late SharedPreferences sharedPreferences;
  PrefsOperator() {
    sharedPreferences = locator<SharedPreferences>();
  }

  saveUserToken(token, name , family) async {
    sharedPreferences.setString("user_name", name);
    sharedPreferences.setString("user_family", family);
    sharedPreferences.setString("user_token", token);
    sharedPreferences.setBool("loggedIn", true);
  }

  getUserToken() async {
    final String? userToken = sharedPreferences.getString('user_token');
    return userToken;
  }

  changeIntroState() async {
    sharedPreferences.setBool("showIntro", false);
  }

  Future<bool> getIntroState() async {
    return sharedPreferences.getBool("showIntro") ?? true;
  }

  Future<bool> getLoggedIn() async {
    return sharedPreferences.getBool("loggedIn") ?? false;
  }

  Future<void> logout() async {
    sharedPreferences.clear();
    sharedPreferences.setBool("showIntro", true);
  }

  isLoggedin() {
    return sharedPreferences.getBool("loggedIn") ?? false;
  }

  getUserBearerToken() {
    final String? userToken = sharedPreferences.getString('user_token');
    return userToken;
  }

  getUsername() {
    final String? username = sharedPreferences.getString('user_name');
    return username;
  }
  getUserFamily() {
    final String? userfamily = sharedPreferences.getString('user_family');
    return userfamily;
  }
  // Printer settings methods
  Future<void> savePrinterAddress(String address) async {
    await sharedPreferences.setString('printer_address', address);
  }

  Future<void> savePrinterName(String name) async {
    await sharedPreferences.setString('printer_name', name);
  }

  String? getPrinterAddress() {
    return sharedPreferences.getString('printer_address');
  }

  String? getPrinterName() {
    return sharedPreferences.getString('printer_name');
  }
}
