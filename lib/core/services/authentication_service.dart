import 'package:shared_preferences/shared_preferences.dart';
import 'package:blocshop/core/helpers/constants.dart';
import 'package:blocshop/core/helpers/shared_pref_helper.dart';

class AuthenticationService {
  static const String tokenValidityKey = 'token_validity_status';
  static const String tokenTimestampKey = 'token_timestamp';

  AuthenticationService();

  Future<void> setToken(String token) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(SharedPrefKeys.userToken, token);
    await SharedPrefHelper.setData(tokenValidityKey, true);
    await SharedPrefHelper.setData(
        tokenTimestampKey, DateTime.now().millisecondsSinceEpoch);
  }

  Future<bool> isAuthenticated() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(SharedPrefKeys.userToken);
    final isValid = SharedPrefHelper.getBool(tokenValidityKey);
    final timestamp = SharedPrefHelper.getInt(tokenTimestampKey);

    if (token == null || !isValid) {
      return false;
    }

    // Check if token is still valid (expires after 48 hours)
    final tokenAge = DateTime.now().millisecondsSinceEpoch - (timestamp ?? 0);
    return tokenAge < const Duration(hours: 48).inMilliseconds;
  }

  Future<void> clearAuthToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove(SharedPrefKeys.userToken);
    await SharedPrefHelper.setData(tokenValidityKey, false);
    await SharedPrefHelper.setData(tokenTimestampKey, 0);
  }

  Future<String?> getAuthToken() async {
    bool isValid = SharedPrefHelper.getBool(tokenValidityKey);
    if (!isValid) {
      return null;
    }
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString(SharedPrefKeys.userToken);
    return token?.isNotEmpty == true ? token : null;
  }

  Future<String?> getToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(SharedPrefKeys.userToken);
  }

  Future<void> invalidateToken() async {
    await SharedPrefHelper.setData(tokenValidityKey, false);
  }
}
