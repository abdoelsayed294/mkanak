import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

import 'auth_local_data_source.dart';

@LazySingleton(as: AuthLocalDataSource)
class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final FlutterSecureStorage secureStorage;

  AuthLocalDataSourceImpl({required this.secureStorage});

  static const String accessTokenKey = 'ACCESS_TOKEN';
  static const String refreshTokenKey = 'REFRESH_TOKEN';

  @override
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    try {
      await secureStorage.write(key: accessTokenKey, value: accessToken);

      await secureStorage.write(key: refreshTokenKey, value: refreshToken);
    } catch (e) {
      await clearTokens();
      rethrow;
    }
  }

  @override
  Future<String?> getAccessToken() {
    return secureStorage.read(key: accessTokenKey);
  }

  @override
  Future<String?> getRefreshToken() {
    return secureStorage.read(key: refreshTokenKey);
  }

  @override
  Future<void> clearTokens() async {
    await secureStorage.delete(key: accessTokenKey);
    await secureStorage.delete(key: refreshTokenKey);
  }
}
