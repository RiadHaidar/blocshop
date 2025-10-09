import 'package:blocshop/core/helpers/constants.dart';
import 'package:blocshop/core/helpers/shared_pref_helper.dart';

class AuthenticationService {
  AuthenticationService();

  Future<void> setToken(String token, String expiresAtUtc) async {
    await SharedPrefHelper.setData(SharedPrefKeys.userToken, token);
    // Parse UTC timestamp string and convert to milliseconds since epoch
    final expirationDateTime = DateTime.parse(expiresAtUtc);
    final expirationTime = expirationDateTime.millisecondsSinceEpoch;
    await SharedPrefHelper.setData(SharedPrefKeys.timeStamp, expirationTime);
  }

  Future<bool> isAuthenticated() async {
    final token = SharedPrefHelper.getString(SharedPrefKeys.userToken);

    // No token exists
    if (token == null || token.isEmpty) {
      return false;
    }

    final timestamp = SharedPrefHelper.getInt(SharedPrefKeys.timeStamp);

    if (timestamp == null) {
      return false; // Not authenticated if no timestamp
    }

    final currentTime = DateTime.now().millisecondsSinceEpoch;

    // Token is expired if current time >= expiration timestamp
    return currentTime < timestamp;
  }

  Future<void> clearAuthToken() async {
    await SharedPrefHelper.removeData(SharedPrefKeys.userToken);

    await SharedPrefHelper.removeData(SharedPrefKeys.timeStamp);
  }



  Future<String?> getToken() async {
    return SharedPrefHelper.getString(SharedPrefKeys.userToken);
  }
}
