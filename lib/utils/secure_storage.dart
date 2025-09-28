import 'constants.dart';

class SecureStorage {
  static Future<void> storeUID(String uId) async {
    if (uId.isNotEmpty) {
      await secureStorage.write(key: 'uid', value: uId);
    } else if (uId.isEmpty) {
      // Get.snackbar("token", "token is empty");
    }
  }
  // static Future<void> storeToken(String token) async =>
  //     await secureStorage.write(key: 'token', value: token);

  static Future<String> getUID() async =>
      await secureStorage.read(key: 'uid') ?? '';

  static Future<void> removeUID() async =>
      await secureStorage.delete(key: 'uid');

  static Future<void> storeRefreshToken(String token) async =>
      await secureStorage.write(key: 'refreshToken', value: token);

  static Future<String> getRefreshToken() async =>
      await secureStorage.read(key: 'refreshToken') ?? '';

  static Future<void> removeRefreshToken() async =>
      await secureStorage.delete(key: 'refreshToken');

  static Future<void> storeEmail(String email) async =>
      await secureStorage.write(key: 'email', value: email);

  static Future<String> getEmail() async =>
      await secureStorage.read(key: 'email') ?? '';

  static Future<void> removeEmail() async =>
      await secureStorage.delete(key: 'email');
}
